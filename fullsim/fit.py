#!/usr/bin/env python3
"""Transverse impact-parameter (d0) resolution of single muons: full simulation vs Delphes.

    ./run.sh python fullsim/fit.py [DETOPT_FULLSIM_DIR]

For each design in fullsim/designs.txt:

Full simulation (Geant4 hits from fullsim/run_sim.sh). Hits of the muon itself only: not
flagged as secondary and with more than half the muon's momentum (Geant4 credits hits of
unsaved delta rays to the muon, in the drift chamber without the flag). Vertex barrel hits are used as they are; drift-chamber
and silicon-wrapper hits within a road around the true trajectory are averaged per layer / sensor
(Geant4 makes one hit per step and credits soft secondaries to the muon). Each point is
smeared along phi with the Delphes card's resolution for that layer (layer 1: the design's
hit resolution). A circle (d0, phi0, curvature), with the curvature stepped at the drift
chamber's inner wall by the energy lost before it (as a Kalman fit corrects for mean dE/dx;
taken from the muon's momentum at its drift-chamber hits), is fitted by weighted least squares, the
weights including multiple-scattering correlations from each layer's x/X0 (Highland, as an
optimal fit or a Kalman filter would). The scattering itself is Geant4's, through the real
stave geometry. Residual: fitted d0 minus the true d0 (0: muons start at the origin).

Delphes: Track.D0 of the same muons with the design's card (TrackCovariance).

Resolution: half-width of the central 68 % of the d0 residuals, per momentum, with a
bootstrap error. Writes $DETOPT_RUNS/_fullsim/d0_resolution.json.
"""

import json
import os
import sys
from pathlib import Path

import awkward as ak
import numpy as np
import uproot

HERE = Path(__file__).resolve().parent
B_T = 2.0
MOMENTA_GEV = (1.0, 2.0, 5.0, 10.0, 20.0, 50.0)
MUON_MASS = 0.1056583755
SECONDARY_BIT = 1 << 30

# x/X0 of the scatterers in the fit's weights (Delphes card values; layer 1: the design's;
# beam pipe: the full-simulation geometry, fullsim/material.py).
BEAMPIPE = (10.4, 0.0061)
LAYERS_2_ON = ((23.7, 0.0033), (34.0, 0.0033), (130.0, 0.0044), (315.0, 0.0044), (345.0, 0.00084))
DCH_LAYER_X0 = 0.0147748 / 579
DCH_RADII = 360.0 + 14.7748 * np.arange(112)  # cards/idea_template.tcl
WRAPPER_X0 = 0.00047 / 0.0937


def sigma_rphi(r_mm: np.ndarray, layer1_um: float) -> np.ndarray:
    """Point resolution along phi [mm] by radius (cards/idea_template.tcl)."""
    s = np.full(r_mm.shape, 0.100)          # drift chamber
    s[r_mm < 20.5] = layer1_um / 1e3        # layer 1 (13.7 or 17.5 mm)
    s[(r_mm >= 20.5) & (r_mm < 200)] = 0.003
    s[(r_mm >= 200) & (r_mm < 340)] = 0.007
    s[r_mm > 2000] = 0.007                  # silicon wrapper
    return s


R_DCH = 345.0  # drift-chamber inner wall [mm]: where the energy-loss step is applied


def residuals(par, pts, ratio=1.0):
    """Signed distance of each point from the trajectory (d0, phi0, kappa). With ratio != 1
    the trajectory is two arcs joined smoothly at R_DCH, the outer one with curvature
    kappa * ratio: the energy lost in the beam pipe and vertex detector (mean dE/dx, as a
    Kalman fit would apply; ratio = p at the origin / p in the drift chamber)."""
    d0, phi0, kappa = par
    s, c = np.sin(phi0), np.cos(phi0)
    cx, cy = -d0 * s - s / kappa, d0 * c + c / kappa
    res = np.hypot(pts[:, 0] - cx, pts[:, 1] - cy) - 1 / abs(kappa)
    if ratio == 1.0:
        return res
    # point and direction where the first arc reaches R_DCH (Newton on |pos(t)| = R_DCH)
    t = 2 / kappa * np.arcsin(np.clip(kappa * R_DCH / 2, -1, 1))
    for _ in range(4):
        psi = phi0 + kappa * t
        px, py = cx + np.sin(psi) / kappa, cy - np.cos(psi) / kappa
        t -= (px * px + py * py - R_DCH ** 2) / (2 * (px * np.cos(psi) + py * np.sin(psi)))
    psi = phi0 + kappa * t
    px, py = cx + np.sin(psi) / kappa, cy - np.cos(psi) / kappa
    k2 = kappa * ratio
    c2x, c2y = px - np.sin(psi) / k2, py + np.cos(psi) / k2
    outer = np.hypot(pts[:, 0], pts[:, 1]) > R_DCH
    res[outer] = np.hypot(pts[outer, 0] - c2x, pts[outer, 1] - c2y) - 1 / abs(k2)
    return res


def road_distance(pts, phi0, kappa):
    """Distance along phi [mm] of each point from the true trajectory (d0 = 0) at the same
    radius, on the outgoing arc only (the full circle also passes near hits on its far side)."""
    r = np.hypot(pts[:, 0], pts[:, 1])
    phi_pred = phi0 + np.arcsin(np.clip(kappa * r / 2, -1, 1))
    dphi = np.angle(np.exp(1j * (np.arctan2(pts[:, 1], pts[:, 0]) - phi_pred)))
    return r * np.abs(dphi)


def fit_track(pts, sig, scatter, p, sin_theta, kappa0, phi0, ratio=1.0):
    """Gauss-Newton fit from the truth; returns (d0, d0_error) in mm."""
    r = np.hypot(pts[:, 0], pts[:, 1])
    beta = p / np.hypot(p, MUON_MASS)
    V = np.diag(sig ** 2)
    # Highland with the logarithmic term of the total thickness (applying it layer by layer
    # would shrink the scattering of the many thin drift-chamber layers about threefold)
    x_tot = sum(xk for _, xk in scatter) / sin_theta
    log_term = (1 + 0.038 * np.log(x_tot)) ** 2
    for rk, xk in scatter:
        th2 = (0.0136 / (beta * p)) ** 2 * (xk / sin_theta) * log_term
        lever = np.clip(r - rk, 0, None)
        V += th2 * np.outer(lever, lever)
    W = np.linalg.inv(V)
    par = np.array([0.0, phi0, kappa0])
    for _ in range(4):
        f = residuals(par, pts, ratio)
        J = np.empty((len(f), 3))
        for i, h in enumerate((1e-4, 1e-6, abs(kappa0) * 1e-4)):
            dp = np.zeros(3); dp[i] = h
            J[:, i] = (residuals(par + dp, pts, ratio) - f) / h
        cov = np.linalg.inv(J.T @ W @ J)
        par = par - cov @ (J.T @ W @ f)
    return par[0], np.sqrt(cov[0, 0])


def load_sim(files):
    cols = {}
    for c in ("VertexBarrelCollection", "DCHCollection", "SiWrBCollection"):
        cols[c] = [f"{c}/{c}.{v}" for v in ("cellID", "quality", "position.x", "position.y",
                                             "momentum.x", "momentum.y", "momentum.z")]
    mc = ["MCParticles/MCParticles.generatorStatus", "MCParticles/MCParticles.momentum.x",
          "MCParticles/MCParticles.momentum.y", "MCParticles/MCParticles.momentum.z",
          "MCParticles/MCParticles.charge"]
    for f in files:
        t = uproot.open(f)["events"]
        yield t.arrays(mc + sum(cols.values(), []), library="ak"), cols


# Grouping keys from the cellIDs (low bits; the upper 32 bits change from step to step).
# Drift chamber "system:5,superlayer:5,layer:4,...": one point per layer crossed.
# Silicon wrapper (GlobalTrackerReadoutID, 32 bits): one point per sensor.
GROUP_KEY = {"DCHCollection": lambda c: (c >> 5) & 0x1FF, "SiWrBCollection": lambda c: c & 0xFFFFFFFF}


def per_cell(cell, x, y):
    """Average the step hits sharing a grouping key."""
    if len(cell) == 0:
        return np.zeros((0, 2))
    u, inv = np.unique(cell, return_inverse=True)
    n = np.bincount(inv)
    return np.column_stack([np.bincount(inv, x) / n, np.bincount(inv, y) / n])


def fullsim(name: str, w: Path, layer1_r: float, layer1_x0: float, layer1_um: float, rng,
            use_dch: bool = True) -> dict:
    """Fitted d0 of every muon. use_dch=False: vertex and silicon-wrapper points only (the
    drift chamber stays in as material)."""
    files = sorted((w / "sim" / name).glob("chunk_*.edm4hep.root"))
    scatter_fixed = [BEAMPIPE, (layer1_r, layer1_x0)] + list(LAYERS_2_ON)
    out = {"p": [], "d0": [], "d0_err": [], "has_layer1": [], "n_hits": [], "skipped": 0}
    for arr, cols in load_sim(files):
        for ev in range(len(arr)):
            st = ak.to_numpy(arr["MCParticles/MCParticles.generatorStatus"][ev])
            i = int(np.where(st == 1)[0][0])
            px, py, pz = (float(arr[f"MCParticles/MCParticles.momentum.{a}"][ev][i]) for a in "xyz")
            q = float(arr["MCParticles/MCParticles.charge"][ev][i])
            pt, p = np.hypot(px, py), np.sqrt(px * px + py * py + pz * pz)
            k_mag = 0.299792458 * B_T / (pt * 1e3)  # 1/mm
            phi0 = np.arctan2(py, px)
            hits = {}
            for c, k in cols.items():
                # the muon's own steps: not flagged as secondary, and carrying the muon's
                # momentum (Geant4 credits hits of unsaved delta rays to the muon; in the drift
                # chamber without the flag)
                ph = np.sqrt(sum(ak.to_numpy(arr[k[j]][ev]).astype(float) ** 2 for j in (4, 5, 6)))
                prim = ((ak.to_numpy(arr[k[1]][ev]) & SECONDARY_BIT) == 0) & (ph > 0.5 * p)
                hits[c] = tuple(ak.to_numpy(arr[k[j]][ev])[prim] for j in (0, 2, 3)) + (ph[prim],)
            vtx = np.column_stack(hits["VertexBarrelCollection"][1:3])
            if len(vtx) < 3:
                continue
            # field orientation: the curvature sign that fits the vertex hits
            chi = [np.median(road_distance(vtx, phi0, s * q * k_mag)) for s in (1, -1)]
            kappa = (1 if chi[0] < chi[1] else -1) * q * k_mag
            # truth-seeded road: Geant4 also credits soft secondaries' hits to the muon and
            # flags only some of them; keep hits near the true trajectory (vertex: 1 mm + 2 mm/p,
            # drift chamber and wrapper: 3 mm + 20 mm/p, wide against multiple scattering),
            # then one point per drift-chamber layer / wrapper sensor
            vtx = vtx[road_distance(vtx, phi0, kappa) < 1.0 + 2.0 / p]
            if len(vtx) < 3:  # too few vertex points to fit (counted as not fitted)
                out["skipped"] += 1
                continue
            pts = [vtx]
            p_dch = []
            for c in ("DCHCollection", "SiWrBCollection") if use_dch else ("SiWrBCollection",):
                cell, x, y, ph = hits[c]
                xy = np.column_stack([x, y])
                near = road_distance(xy, phi0, kappa) < 3.0 + 20.0 / p
                pts.append(per_cell(GROUP_KEY[c](cell[near].astype(np.uint64)), x[near], y[near]))
                if c == "DCHCollection":
                    p_dch = ph[near]
            # energy loss up to the drift chamber, from the muon's momentum at its hits there
            ratio = p / np.median(p_dch) if len(p_dch) else 1.0
            pts = np.vstack(pts)
            r = np.hypot(pts[:, 0], pts[:, 1])
            has1 = bool(np.any(np.abs(r - layer1_r) < 3.0))
            sig = sigma_rphi(r, layer1_um)
            tang = np.column_stack([-pts[:, 1], pts[:, 0]]) / r[:, None]
            pts = pts + tang * (sig * rng.standard_normal(len(r)))[:, None]
            scatter = scatter_fixed + [(rk, DCH_LAYER_X0) for rk in DCH_RADII] + [(2040.0, WRAPPER_X0)]
            try:
                d0, err = fit_track(pts, sig, scatter, p, pt / p, kappa, phi0, ratio)
            except np.linalg.LinAlgError:  # degenerate point set (counted as not fitted)
                out["skipped"] += 1
                continue
            for key, v in (("p", p), ("d0", d0), ("d0_err", err), ("has_layer1", has1), ("n_hits", len(r))):
                out[key].append(v)
    return {k: (np.array(v) if isinstance(v, list) else v) for k, v in out.items()}


def delphes(name: str, w: Path) -> dict:
    t = uproot.open(w / "delphes" / f"{name}.root")["Delphes"]  # name: design or design_vtxwrap
    a = t.arrays(["Track.D0", "Track.ErrorD0", "Track.P"], library="ak")
    one = ak.num(a["Track.D0"]) == 1
    return {"p": ak.to_numpy(ak.firsts(a["Track.P"][one])), "d0": ak.to_numpy(ak.firsts(a["Track.D0"][one])),
            "d0_err": ak.to_numpy(ak.firsts(a["Track.ErrorD0"][one]))}


def width68(x, rng, n_boot=200):
    h = lambda v: 0.5 * (np.percentile(v, 84.135) - np.percentile(v, 15.865))  # noqa: E731
    boot = [h(rng.choice(x, len(x))) for _ in range(n_boot)]
    return float(h(x)), float(np.std(boot))


def summarise(d: dict, rng, mask=None) -> list[dict]:
    rows = []
    for p in MOMENTA_GEV:
        sel = np.abs(d["p"] - p) < 0.01 * p
        if mask is not None:
            sel &= mask
        um = 1e3 * d["d0"][sel]
        w, e = width68(um, rng)
        rows.append({"p_gev": p, "n": int(sel.sum()), "sigma_d0_um": w, "sigma_d0_um_err": e,
                     "mean_d0_err_um": float(1e3 * np.mean(d["d0_err"][sel])),
                     "rms_d0_um": float(np.std(um)),
                     "tail_fraction": float(np.mean(np.abs(um) > 5 * w))})
    return rows


def main(w: Path) -> dict:
    rng = np.random.default_rng(20261202)
    res = {}
    for line in (HERE / "designs.txt").read_text().splitlines():
        if not line.strip() or line.startswith("#"):
            continue
        name, r, x0, um = line.split()
        r, x0, um = float(r), float(x0), float(um)
        fs = fullsim(name, w, r, x0 / 100, um, rng)
        fv = fullsim(name, w, r, x0 / 100, um, rng, use_dch=False)
        res[name] = {"design": {"inner_radius_mm": r, "material_x0_percent": x0, "hit_resolution_um": um},
                     # vertex + drift chamber + silicon wrapper (as Delphes' IDEA card)
                     "fullsim": summarise(fs, rng, fs["has_layer1"]),
                     "delphes": summarise(delphes(name, w), rng),
                     # vertex + silicon wrapper only, drift chamber as material (both simulations)
                     "fullsim_vtxwrap": summarise(fv, rng, fv["has_layer1"]),
                     "delphes_vtxwrap": summarise(delphes(f"{name}_vtxwrap", w), rng),
                     "fullsim_layer1_hit_fraction": float(np.mean(fs["has_layer1"])),
                     "fullsim_not_fitted": int(fs["skipped"])}
        print(name, json.dumps(res[name], indent=1))
    out = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs")) / "_fullsim"
    out.mkdir(parents=True, exist_ok=True)
    (out / "d0_resolution.json").write_text(json.dumps(res, indent=2))
    return res


if __name__ == "__main__":
    main(Path(sys.argv[1]) if len(sys.argv) > 1 else Path(os.environ.get("SCRATCH", ".")) / "detopt-fullsim")
