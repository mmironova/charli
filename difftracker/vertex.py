"""Five-layer IDEA vertex barrel layouts for difftracker.full, a physics-weighted
objective and a bounded gradient-based optimiser.

Design variables, per barrel layer k = 1..5 of the card (VTXLOW x 3, VTXHIGH x 2): radius,
material (% X0 at normal incidence) and hit resolution (um, every measured side). Bounds
and sources: detopt.design.VERTEX_* (radii ordered in the vertex volume, at least a
minimum gap apart; material and resolution by layer technology). A layer's length scales
with its radius (same polar-angle coverage) unless scale_length=False. Everything else
(beam pipe, disks, drift chamber, wrapper) stays as in the card.

Objective: J = (<ln sigma_d0> + <ln sigma_z0>) / 2 over a fixed sample of tracks (by
default charm-hadron decay products in Z(nunu)H(cc) events, scripts/difftracker_track_spectrum.py),
i.e. the log of the geometric-mean impact-parameter resolution: a 1 % gain on every
track lowers J by 0.01, whatever the momentum. Costs for trade-off fronts: silicon area,
lam * ln(area / baseline area), and technology effort, lam * sum ln(baseline / value) over
the free material and resolution parameters (less material is not a cost by itself: it
improves J; making it is the cost).
"""
from __future__ import annotations

import json
from pathlib import Path
from typing import NamedTuple

import jax
import jax.numpy as jnp
import numpy as np
from scipy.optimize import minimize

from detopt.design import (BASELINE, VERTEX_BASELINE, VERTEX_ENVELOPE_MM, VERTEX_LAYER_BOUNDS,
                           VERTEX_MIN_GAP_MM)

from . import full
from .design import params_from_radii, radii_from_params
from .idea_card import detector_for_design, vertex_barrel_layers

N_LAYERS = 5


class Layout(NamedTuple):
    base: full.Detector
    idx: jnp.ndarray      # (5,) layer indices of the vertex barrels in base
    m_vtx: jnp.ndarray    # (m,) which vertex layer a measurement belongs to, -1 if none
    r0: jnp.ndarray       # (5,) card radii [m]
    lo0: jnp.ndarray
    hi0: jnp.ndarray


def baseline_layout(drift_chamber_measures: bool = True) -> Layout:
    base = detector_for_design(BASELINE, drift_chamber_measures)
    idx = vertex_barrel_layers(base)
    assert len(idx) == N_LAYERS
    m_vtx = np.full(base.m_layer.shape, -1)
    for k, i in enumerate(idx):
        m_vtx[np.asarray(base.m_layer) == i] = k
    idx = jnp.asarray(idx)
    return Layout(base, idx, jnp.asarray(m_vtx), base.pos[idx], base.lo[idx], base.hi[idx])


def detector(layout: Layout, radius_m, x_over_x0, sigma_m, scale_length: bool = True) -> full.Detector:
    det, i = layout.base, layout.idx
    scale = radius_m / layout.r0 if scale_length else jnp.ones(N_LAYERS)
    on = layout.m_vtx >= 0
    return det._replace(
        pos=det.pos.at[i].set(radius_m),
        lo=det.lo.at[i].set(layout.lo0 * scale),
        hi=det.hi.at[i].set(layout.hi0 * scale),
        x_over_x0=det.x_over_x0.at[i].set(x_over_x0),
        m_sigma=jnp.where(on, jnp.asarray(sigma_m)[jnp.clip(layout.m_vtx, 0, None)], det.m_sigma),
    )


def baseline_values():
    """(radius [mm], material [% X0], resolution [um]) of the card, as arrays."""
    return tuple(np.array(VERTEX_BASELINE[k], dtype=float)
                 for k in ("radius_mm", "material_x0_percent", "hit_resolution_um"))


def load_tracks(path, which: str = "charm"):
    """(pT, theta, mass) arrays of the fixed track subsample of track_spectrum.json."""
    data = json.loads(Path(path).read_text())
    t = [data["tracks"][i] for i in data["subsample"][which]]
    p = np.array([x["p_gev"] for x in t]); th = np.array([x["theta"] for x in t])
    return jnp.asarray(p * np.sin(th)), jnp.asarray(th), jnp.asarray([x["mass_gev"] for x in t])


def make_metrics(layout: Layout, tracks, scale_length: bool = True):
    """f(radius_mm, material_pct, resolution_um) -> dict of geometric-mean sigma_d0 and
    sigma_z0 [um] and J, differentiable."""
    pt, th, mass = tracks

    def metrics(radius_mm, material_pct, resolution_um):
        det = detector(layout, radius_mm / 1e3, material_pct / 100.0, resolution_um / 1e6, scale_length)
        res = full.resolutions_batch_mass(det, pt, th, mass)
        ld0, lz0 = jnp.mean(jnp.log(res[:, 0] * 1e6)), jnp.mean(jnp.log(res[:, 1] * 1e6))
        return {"J": 0.5 * (ld0 + lz0), "gm_d0_um": jnp.exp(ld0), "gm_z0_um": jnp.exp(lz0)}

    return metrics


# --- optimiser ---------------------------------------------------------------------------
class Problem(NamedTuple):
    """Which variable groups are free, their bounds, the fixed values, and the cost term."""
    free: tuple            # subset of ("radius", "material", "resolution")
    envelope_mm: tuple
    min_gap_mm: float
    material_bounds: np.ndarray    # (5, 2)
    resolution_bounds: np.ndarray  # (5, 2)
    fixed: tuple           # baseline (radius_mm, material_pct, resolution_um) arrays
    lam_area: float = 0.0          # + lam * ln(silicon area / baseline area)
    lam_effort: float = 0.0        # + lam * technology effort (see technology_effort)
    scale_length: bool = True
    area_weight: tuple = (1.0,) * N_LAYERS  # cost per m^2 of each layer relative to silicon


def technology_effort(x, s, prob: Problem):
    """sum over free layers of ln(baseline / value) for material and resolution: halving any
    one layer's material or hit resolution costs ln 2, whichever layer it is. At the
    optimum of J + lam * effort, every free parameter's elasticity d J / d ln(value) is lam
    (or the parameter sits at a bound)."""
    e = 0.0
    if "material" in prob.free:
        e = e + jnp.sum(jnp.log(jnp.asarray(prob.fixed[1]) / x))
    if "resolution" in prob.free:
        e = e + jnp.sum(jnp.log(jnp.asarray(prob.fixed[2]) / s))
    return e


def default_problem(free=("radius", "material", "resolution"), improve_only: bool = True, **kw) -> Problem:
    """The sourced bounds; with improve_only (default) material and resolution can only
    improve on the fixed (baseline) values: their upper bounds are capped there, so the
    technology effort counts upgrades only (degrading a layer earns no credit for another;
    layers differ in technology and area, so there is no exchange rate between them)."""
    args = dict(free=tuple(free), envelope_mm=VERTEX_ENVELOPE_MM, min_gap_mm=VERTEX_MIN_GAP_MM,
                material_bounds=np.array(VERTEX_LAYER_BOUNDS["material_x0_percent"]),
                resolution_bounds=np.array(VERTEX_LAYER_BOUNDS["hit_resolution_um"]),
                fixed=baseline_values())
    args.update(kw)
    if improve_only:
        for i, key in ((1, "material_bounds"), (2, "resolution_bounds")):
            b = np.array(args[key], dtype=float)
            b[:, 1] = np.minimum(b[:, 1], np.asarray(args["fixed"][i], dtype=float))
            if np.any(b[:, 0] > b[:, 1]):
                raise ValueError(f"{key}: a fixed value is below its lower bound")
            args[key] = b
    return Problem(**args)


def _unpack(u, prob: Problem):
    r, x, s = (jnp.asarray(v) for v in prob.fixed)
    k = 0
    if "radius" in prob.free:
        r = radii_from_params(u[k:k + N_LAYERS + 1], *prob.envelope_mm, prob.min_gap_mm); k += N_LAYERS + 1
    if "material" in prob.free:
        x = u[k:k + N_LAYERS]; k += N_LAYERS
    if "resolution" in prob.free:
        s = u[k:k + N_LAYERS]; k += N_LAYERS
    return r, x, s


def _pack(r, x, s, prob: Problem):
    parts, bounds = [], []
    if "radius" in prob.free:
        parts.append(np.asarray(params_from_radii(jnp.asarray(r), *prob.envelope_mm, prob.min_gap_mm)))
        bounds += [(None, None)] * (N_LAYERS + 1)
    if "material" in prob.free:
        parts.append(np.asarray(x)); bounds += [tuple(b) for b in prob.material_bounds]
    if "resolution" in prob.free:
        parts.append(np.asarray(s)); bounds += [tuple(b) for b in prob.resolution_bounds]
    return np.concatenate(parts), bounds


def silicon_area_m2(layout: Layout, radius_mm, scale_length: bool = True, weight=None):
    """Barrel sensor area of the five layers, sum of w_k 2 pi r_k (hi_k - lo_k) (lengths
    scale with r; weights w_k = 1 by default, see Problem.area_weight)."""
    r = jnp.asarray(radius_mm) / 1e3
    scale = r / layout.r0 if scale_length else jnp.ones(N_LAYERS)
    w = jnp.ones(N_LAYERS) if weight is None else jnp.asarray(weight)
    return jnp.sum(w * 2 * jnp.pi * r * (layout.hi0 - layout.lo0) * scale)


def optimise(metrics, prob: Problem, layout: Layout | None = None, starts=None, n_random: int = 3,
             seed: int = 0, maxiter: int = 200):
    """L-BFGS-B from the baseline and n_random random layouts; returns the best result as
    a dict (radius_mm, material_pct, resolution_um, metrics, costs, every start's loss).
    The area cost needs the layout."""
    # reference: the baseline layout, all silicon, so that a cheaper technology lowers the cost
    area0 = float(silicon_area_m2(layout, VERTEX_BASELINE["radius_mm"], prob.scale_length)) if layout is not None else 1.0

    def loss(u):
        r, x, s = _unpack(u, prob)
        out = metrics(r, x, s)["J"]
        if prob.lam_area:
            out = out + prob.lam_area * jnp.log(silicon_area_m2(layout, r, prob.scale_length, prob.area_weight) / area0)
        if prob.lam_effort:
            out = out + prob.lam_effort * technology_effort(x, s, prob)
        return out

    vg = jax.jit(jax.value_and_grad(loss))
    rng = np.random.default_rng(seed)
    r0, x0, s0 = prob.fixed
    inits = [(r0, x0, s0)] + list(starts or [])
    for _ in range(n_random):
        lo, hi = prob.envelope_mm
        r = np.sort(rng.uniform(lo, hi, N_LAYERS))
        r = lo + np.arange(N_LAYERS) * prob.min_gap_mm + (r - lo) * (hi - lo - (N_LAYERS - 1) * prob.min_gap_mm) / (hi - lo)
        x = rng.uniform(*prob.material_bounds.T); s = rng.uniform(*prob.resolution_bounds.T)
        inits.append((r, x, s))
    best, runs = None, []
    for r, x, s in inits:
        u0, bounds = _pack(r, x, s, prob)
        res = minimize(lambda u: tuple(np.asarray(v, dtype=float) for v in vg(jnp.asarray(u))), u0,
                       jac=True, method="L-BFGS-B", bounds=bounds, options={"maxiter": maxiter})
        runs.append(float(res.fun))
        if best is None or res.fun < best.fun:
            best = res
    r, x, s = (np.asarray(v) for v in _unpack(jnp.asarray(best.x), prob))
    m = {k: float(v) for k, v in metrics(jnp.asarray(r), jnp.asarray(x), jnp.asarray(s)).items()}
    area = float(silicon_area_m2(layout, r, prob.scale_length)) if layout is not None else float("nan")
    w_area = float(silicon_area_m2(layout, r, prob.scale_length, prob.area_weight)) if layout is not None else float("nan")
    return {"radius_mm": r.tolist(), "material_pct": x.tolist(), "resolution_um": s.tolist(), "metrics": m,
            "material_sum_pct": float(np.sum(x)), "area_m2": area, "weighted_area_m2": w_area,
            "effort": float(technology_effort(jnp.asarray(x), jnp.asarray(s), prob)),
            "loss": float(best.fun), "loss_per_start": runs,
            "converged": bool(best.success), "message": str(best.message)}


# --- thin-film sensor scenario -----------------------------------------------------------
# No thin-film (TFT, a-Si:H, IGZO, organic, perovskite) tracking sensor has a measured MIP
# efficiency, spatial resolution or material budget (literature search, 2026-12-03): the
# best measured MIP signal-to-noise of a-Si:H is about 5 [Menichelli et al.,
# arXiv:2002.10848 p.2; Front. Phys. 10 (2022) 943306]. The scenario therefore uses the
# projections of the thin-film tracker concept [Metcalfe et al., arXiv:1411.1794]:
#   - material ~1 % X0 per layer: "approximately 50 um ... roughly 6 g/cm3 and would be
#     approximately 0.01 radiation lengths per layer" [p.5];
#   - resolution "better than 10 um" [p.2] (pixels "can easily be scaled under 10 um", p.5);
#     10 um is the conservative value, the scan also covers 3 and 5 um;
#   - cost "100 times less than that of Si-CMOS" [Snowmass Novel Sensors, arXiv:2202.11828
#     Sec. 5 p.8], i.e. an area-cost weight of 0.01 per m^2 relative to silicon.
# Comparison: the IDEA ultra-light inner option, 0.075 % X0 per layer [arXiv:2502.21223 p.11];
# ITS3 ~0.09 % X0 [arXiv:2510.11463 p.3]; the card's outer barrels, 0.443 % X0.
THIN_FILM = {"material_x0_percent": 1.0, "hit_resolution_um": 10.0, "area_cost_weight": 0.01}
THIN_FILM_LAYERS = {"l1": (0,), "inner": (0, 1, 2), "l4": (3,), "l5": (4,), "outer": (3, 4), "all": (0, 1, 2, 3, 4)}


def thin_film_values(layers, material_pct=THIN_FILM["material_x0_percent"],
                     resolution_um=THIN_FILM["hit_resolution_um"], base=None):
    """(radius_mm, material_pct, resolution_um, area_weight) with the given layers (0-based)
    replaced by thin-film sensors."""
    r, x, s = (np.array(v, dtype=float) for v in (base or baseline_values()))
    w = np.ones(N_LAYERS)
    i = list(layers)
    x[i], s[i], w[i] = material_pct, resolution_um, THIN_FILM["area_cost_weight"]
    return r, x, s, w
