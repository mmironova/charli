"""The IDEA tracker of a Delphes card as a difftracker.Tracker.

Reads the ``TrackCovariance`` ``DetectorGeometry`` table and the field (``set B``) from
a card, by default ``cards/idea_template.tcl`` with its three ``@@...@@`` placeholders
filled from a :class:`detopt.design.Design`. Only barrel rows (type 1) are used: the
transverse-plane model is for tracks near theta = 90 degrees, where the disks are not
crossed (the full-simulation muons have theta in 80-100 degrees).

Row columns (card comments): type, label, zmin, zmax, r, w, X0, n_meas, stereo_up,
stereo_down, reso_up, reso_down, flag. A row is a measurement layer if flag = 1 and it
has an r*phi measurement; its r*phi resolution combines the measured sides,
1 / sigma^2 = sum over sides of cos(stereo)^2 / reso^2 (the stereo coupling to z is
neglected). Every row contributes material w / X0.

``idea_tracker(radius_mm, material_pct, resolution_um)`` returns the same tracker with
the three inner-layer parameters as JAX values, so it is differentiable in them.
"""
from __future__ import annotations

import re
from dataclasses import dataclass
from pathlib import Path

import jax.numpy as jnp
import numpy as np

from .model import Tracker

REPO = Path(__file__).resolve().parents[1]
TEMPLATE = REPO / "cards" / "idea_template.tcl"


@dataclass(frozen=True)
class Row:
    kind: int
    label: str
    zmin: float
    zmax: float
    r: float
    w: float
    x0: float
    n_meas: int
    stereo: tuple[float, float]
    reso: tuple[float, float]
    measures: bool

    @property
    def x_over_x0(self) -> float:
        return self.w / self.x0

    @property
    def rphi_sigma(self) -> float | None:
        """Effective r*phi resolution (m), or None if the row measures no r*phi."""
        info = sum(np.cos(a) ** 2 / s**2 for a, s in zip(self.stereo[: self.n_meas], self.reso[: self.n_meas]) if s > 0)
        if not self.measures or info < 1e-6:
            return None
        return float(1.0 / np.sqrt(info))


def _geometry_block(text: str) -> str:
    m = re.search(r"set DetectorGeometry \{(.*?)\n\s*\}", text, re.S)
    if not m:
        raise ValueError("no DetectorGeometry block in card")
    return m.group(1)


def parse_rows(text: str) -> list[Row]:
    rows = []
    for line in _geometry_block(text).splitlines():
        parts = line.split()
        if not parts or parts[0].startswith("#"):
            continue
        k, label, *num = parts
        v = [float(x) for x in num]
        rows.append(Row(int(k), label, v[0], v[1], v[2], v[3], v[4], int(v[5]), (v[6], v[7]),
                        (v[8], v[9]), bool(int(v[10]))))
    return rows


def field_tesla(text: str) -> float:
    m = re.search(r"^\s*set B\s+([0-9.eE+-]+)", text, re.M)
    if not m:
        raise ValueError("no 'set B' in card")
    return float(m.group(1))


def tracker_from_card(text: str, drift_chamber_measures: bool = True) -> Tracker:
    """Barrel tracker of a rendered card. drift_chamber_measures=False keeps the drift
    chamber as material only (like the fullsim/Delphes "vtxwrap" variant)."""
    meas, passive = [], []
    for row in parse_rows(text):
        if row.kind != 1:
            continue
        sigma = row.rphi_sigma
        if row.label == "DCH" and not drift_chamber_measures:
            sigma = None
        (passive if sigma is None else meas).append((row, sigma))
    meas.sort(key=lambda t: t[0].r)
    passive.sort(key=lambda t: t[0].r)
    f = lambda rows, attr: jnp.array([getattr(r, attr) for r, _ in rows], dtype=float)
    return Tracker(
        radii=f(meas, "r"),
        sigma=jnp.array([s for _, s in meas], dtype=float),
        x_over_x0=jnp.array([r.x_over_x0 for r, _ in meas], dtype=float),
        passive_radii=f(passive, "r"),
        passive_x_over_x0=jnp.array([r.x_over_x0 for r, _ in passive], dtype=float),
        b_field=field_tesla(text),
        half_length=jnp.array([max(abs(r.zmin), abs(r.zmax)) for r, _ in meas], dtype=float),
        passive_half_length=jnp.array([max(abs(r.zmin), abs(r.zmax)) for r, _ in passive], dtype=float),
    )


def render(design, template: Path = TEMPLATE) -> str:
    """Card text for a detopt Design (same substitution as detopt.design.render_card)."""
    from detopt.design import card_values

    text = template.read_text()
    for name, value in card_values(design).items():
        text = text.replace(f"@@{name}@@", value)
    if "@@" in text:
        raise ValueError("unfilled placeholders")
    return text


def tracker_for_design(design, drift_chamber_measures: bool = True) -> Tracker:
    return tracker_from_card(render(design), drift_chamber_measures)


def _inner_layer_index(trk: Tracker) -> int:
    return int(np.argmin(np.asarray(trk.radii)))


def idea_tracker(radius_mm, material_pct, resolution_um, drift_chamber_measures: bool = True,
                 base: Tracker | None = None) -> Tracker:
    """IDEA tracker with the inner vertex layer set from JAX values (differentiable).

    Units as detopt.design: mm, % X0 (silicon-equivalent, same as w / X0) and um. The
    inner layer is the smallest-radius measurement layer of the baseline card; the
    design must keep it inside layer 2 (detopt.design bounds do).
    """
    if base is None:
        from detopt.design import BASELINE

        base = tracker_for_design(BASELINE, drift_chamber_measures)
    i = _inner_layer_index(base)
    return base._replace(
        radii=base.radii.at[i].set(radius_mm / 1e3),
        x_over_x0=base.x_over_x0.at[i].set(material_pct / 100.0),
        sigma=base.sigma.at[i].set(resolution_um / 1e6),
    )


# --- full model (difftracker.full): every row, barrels and disks, z measurements ---------
def detector_from_card(text: str, drift_chamber_measures: bool = True):
    """All rows of a rendered card as a difftracker.full.Detector: barrels (type 1) and
    disks (type 2), with every measured side (n_meas of them; a side with resolution 0
    measures nothing) and its stereo angle. drift_chamber_measures=False keeps the drift
    chamber as material only."""
    from .full import Detector

    rows = parse_rows(text)
    m_layer, m_side, m_stereo, m_sigma = [], [], [], []
    for i, row in enumerate(rows):
        if not row.measures or (row.label == "DCH" and not drift_chamber_measures):
            continue
        for side in range(min(row.n_meas, 2)):
            if row.reso[side] > 0:
                m_layer.append(i); m_side.append(side); m_stereo.append(row.stereo[side]); m_sigma.append(row.reso[side])
    disk = np.array([r.kind == 2 for r in rows])
    return Detector(
        is_disk=jnp.asarray(disk),
        pos=jnp.array([r.r for r in rows], dtype=float),
        lo=jnp.array([r.zmin for r in rows], dtype=float),
        hi=jnp.array([r.zmax for r in rows], dtype=float),
        x_over_x0=jnp.array([r.x_over_x0 for r in rows], dtype=float),
        m_layer=jnp.array(m_layer, dtype=int),
        m_side=jnp.array(m_side, dtype=int),
        m_stereo=jnp.array(m_stereo, dtype=float),
        m_sigma=jnp.array(m_sigma, dtype=float),
        b_field=field_tesla(text),
    )


def detector_for_design(design, drift_chamber_measures: bool = True):
    return detector_from_card(render(design), drift_chamber_measures)


def vertex_barrel_layers(det) -> np.ndarray:
    """Indices of the vertex barrel layers (measuring barrels inside the drift chamber's
    inner wall, 0.345 m), ordered by radius."""
    pos, disk = np.asarray(det.pos), np.asarray(det.is_disk)
    measured = np.zeros(pos.shape, bool)
    measured[np.asarray(det.m_layer)] = True
    idx = np.where(~disk & measured & (pos < 0.345))[0]
    return idx[np.argsort(pos[idx])]


def idea_detector(radius_mm, material_pct, resolution_um, drift_chamber_measures: bool = True, base=None):
    """The full-model IDEA detector with the inner vertex layer set from JAX values
    (differentiable), units as detopt.design (mm, % X0, um; both sides get the resolution,
    as the card's template does)."""
    if base is None:
        from detopt.design import BASELINE

        base = detector_for_design(BASELINE, drift_chamber_measures)
    i = int(vertex_barrel_layers(base)[0])
    on_layer = base.m_layer == i
    return base._replace(
        pos=base.pos.at[i].set(radius_mm / 1e3),
        x_over_x0=base.x_over_x0.at[i].set(material_pct / 100.0),
        m_sigma=jnp.where(on_layer, resolution_um / 1e6, base.m_sigma),
    )
