"""A detector design point and its rendering into a Delphes card.

The three parameters describe the innermost barrel layer of a vertex detector. Which
detector, card template, baseline and bounds they belong to is set by the collider
configuration (``Design.collider``, see detopt/colliders/):

- ``fcc-ee`` (default): IDEA, the first ``VTXLOW`` line of the ``TrackCovariance``
  geometry in ``cards/idea_template.tcl``; bounds and sources in colliders/fcc_ee.py.
- ``muon-collider``: MAIA, the innermost (double) vertex barrel layer of
  ``cards/maia_template.tcl``; bounds and sources in colliders/muon_collider.py.

The module-level BOUNDS, EXTENDED_BOUNDS, BASELINE and SILICON_X0_M are the FCC-ee ones,
as before the collider configurations existed.

Units and conversions (done here, not in the card)
--------------------------------------------------
The card's geometry table is in SI units. ``card_values`` converts:

==========================  ===============================  ===========================
Design field                Card column                      Conversion
==========================  ===============================  ===========================
``inner_radius_mm``         ``r`` (m)                        ``r_m = r_mm / 1e3``
``material_x0_percent``     ``w``, layer thickness (m)       ``w_m = (pct / 100) * X0_Si``
``hit_resolution_um``       ``reso_up`` and ``reso_down`` (m)  ``sigma_m = sigma_um / 1e6``
==========================  ===============================  ===========================

Material: the card describes a layer by a thickness ``w`` and a radiation
length ``X0``. TrackCovariance uses them only as the ratio ``w / X0`` (multiple
scattering), so the template keeps ``X0`` fixed at the collider's ``silicon_x0_m``
(0.0937 m for both) and the design sets ``w``. A percentage of X0 is therefore a
silicon-equivalent thickness: 0.1 % X0 = 93.7 um of silicon.

Resolution: the same value is written to both measurement sides of the layer.

Numbers are written with ``CARD_FORMAT`` (9 significant digits, ``%g`` style).
This reproduces the stock IDEA card's own spelling ("0.0137", "0.000309", "3e-06"),
so rendering the FCC-ee ``BASELINE`` gives back the stock card byte for byte.

Identity: an FCC-ee design's hash and run name are those of its three parameters only
(unchanged, so existing runs stay valid); other colliders add their name to the hash
and a prefix to the run name, so equal numbers on two colliders never share a run.

BIB proxy (muon collider only): ``bib_proxy="powerlaw"`` or ``"flux"`` drops smeared
tracks with the probability that beam-induced background costs a track
at the design's radius (colliders/muon_collider.py, bib_track_keep; apply_bib_proxy). It adds
``bib_proxy`` to the hash and ``_bib-<model>`` to the run name; without it, hashes and run
names are unchanged.
"""

from __future__ import annotations

import hashlib
import json
import re
from dataclasses import dataclass, field
from pathlib import Path

from . import colliders
from .colliders import PARAMS, Collider
from .colliders import muon_collider as _maia

CARD_FORMAT = "{:.9g}"

_FCC = colliders.get("fcc-ee")
SILICON_X0_M = _FCC.silicon_x0_m
BOUNDS = _FCC.bounds
EXTENDED_BOUNDS = _FCC.extended_bounds


# --- All five vertex barrel layers (used by difftracker's layout optimisation only) -------
# A Design (and detopt.evaluate) varies layer 1 only; these extend its bounds to the other
# barrel layers of the card (VTXLOW 2-3 at 23.7 and 34.0 mm, VTXHIGH at 141 and 315 mm).
# Sources as above, plus [IDEA] Table 1 p.10, Table 2 p.11, pp.9, 11, 15.
#
# Baseline: the stock card's values (radius mm, % X0, um). The IDEA paper places the middle
# barrel at 130 mm [IDEA Table 1 p.10] (k4geo o1_v03 hits: 131 mm); the card has 141 mm.
VERTEX_BASELINE = {
    "radius_mm": (13.7, 23.7, 34.0, 141.0, 315.0),
    "material_x0_percent": (100 * 0.000309 / SILICON_X0_M,) * 3 + (100 * 0.000415 / SILICON_X0_M,) * 2,
    "hit_resolution_um": (3.0, 3.0, 3.0, 3.0, 7.0),
}
#
# Radii: free and ordered inside the vertex volume, at least VERTEX_MIN_GAP_MM apart.
#   - Inner edge: layer 1's bound, 13.7 mm (12.5 mm beyond baseline), see above.
#   - Outer edge: 340 mm. The drift chamber starts at 350 mm [IDEA p.15] (its inner wall
#     at 345 mm in the card); 5 mm are left for the outer barrel's support and services
#     (an assumption, no source).
#   - Minimum gap 1.6 mm: the radial offset of the two half-layers of layer 3, 34 and
#     35.6 mm [IDEA p.9].
#   - Layer lengths scale with radius (same polar-angle coverage), see difftracker/vertex.py.
VERTEX_ENVELOPE_MM = (13.7, 340.0)
VERTEX_ENVELOPE_EXTENDED_MM = (12.5, 340.0)
VERTEX_MIN_GAP_MM = 1.6
#
# Material and resolution per layer (the technology goes with the layer, not its radius):
#   - Layers 1-3 (inner barrel, MAPS staves): as layer 1 above.
#   - Layers 4-5 (middle and outer barrel, ATLASpix3-like hybrid modules, 150 x 50 um^2
#     pixels, 50 um sensors [IDEA p.11]):
#       material 0.25 to 0.886 % X0: lower, the IDEA stave design's 0.25 % X0 per layer at
#       normal incidence [IDEA p.9] (the target of <= 0.3 % X0 per layer is for every
#       layer [VXD p.2]); upper, twice the card's 0.443 % X0, as FCC's heavier variation
#       does for the inner layers [fcccfg].
#       No per-layer % X0 of these modules is published: the FCC Feasibility Study gives
#       "about 1% of a radiation length at normal incidence" for the whole outer vertex
#       detector [arXiv:2505.00272 p.142], i.e. ~0.5 % per layer, inside the bounds.
#       resolution 3 to 14.4 um: lower, the 3 um requirement [VXD Table 1 p.2] (the card's
#       middle-barrel value); upper, binary readout of the 50 um pitch, 50 / sqrt(12).
#       Measured ATLASPix3 (150 um thick, DESY telescope): upper bounds 11.4 / 12.5 um for
#       one- / two-pixel clusters in the 50 um direction [Andreazza et al., JINST 20 (2025)
#       C08010 p.3], 10.6 um for ATLASPix3.1 [arXiv:2501.16887 p.4]; the card's 7 um outer
#       barrel is below what is measured.
VERTEX_LAYER_BOUNDS = {
    "material_x0_percent": ((0.075, 0.66),) * 3 + ((0.25, 0.886),) * 2,
    "hit_resolution_um": ((2.0, 6.0),) * 3 + ((3.0, 14.4),) * 2,
}


def _within(design: Design, bounds: dict[str, tuple[float, float]]) -> list[str]:
    """Names and values of the parameters outside the given bounds."""
    outside = []
    for name, (low, high) in bounds.items():
        value = getattr(design, name)
        if not low <= value <= high:
            outside.append(f"{name}={value} is outside [{low}, {high}]")
    return outside


@dataclass(frozen=True)
class Design:
    """A design point: three parameters of the innermost vertex layer, on one collider."""

    inner_radius_mm: float
    material_x0_percent: float
    hit_resolution_um: float
    collider: str = field(default=colliders.DEFAULT)
    # Beam-induced background proxy, muon collider only: "" (none), "powerlaw" or "flux".
    bib_proxy: str = ""

    def __post_init__(self) -> None:
        config = colliders.get(self.collider)  # raises for an unknown collider
        outside = _within(self, config.extended_bounds)
        if outside:
            raise ValueError(f"{self.collider}: " + "; ".join(outside))
        if self.bib_proxy:
            if self.collider != _maia.NAME:
                raise ValueError(f"bib_proxy is for {_maia.NAME} only, not {self.collider}")
            if self.bib_proxy not in _maia.BIB_PROXIES:
                raise ValueError(f"unknown bib_proxy {self.bib_proxy!r}; known: "
                                 + ", ".join(_maia.BIB_PROXIES))

    @property
    def config(self) -> Collider:
        return colliders.get(self.collider)

    @property
    def beyond_baseline(self) -> bool:
        """True if any parameter is outside the collider's BOUNDS (but inside EXTENDED_BOUNDS)."""
        return bool(_within(self, self.config.bounds))

    def check_allowed(self, beyond_baseline: bool = False) -> None:
        """Raise unless the design is within BOUNDS, or beyond_baseline is allowed."""
        outside = _within(self, self.config.bounds)
        if outside and not beyond_baseline:
            raise ValueError(
                "; ".join(outside)
                + " (beyond baseline: pass --beyond-baseline to run it anyway)"
            )

    def parameters(self) -> dict[str, float]:
        """The three parameters."""
        return {p: getattr(self, p) for p in PARAMS}

    def to_dict(self) -> dict:
        """The three parameters, plus the collider unless it is the default (FCC-ee).
        Design(**d.to_dict()) == d."""
        d = self.parameters()
        if self.collider != colliders.DEFAULT:
            d["collider"] = self.collider
        if self.bib_proxy:
            d["bib_proxy"] = self.bib_proxy
        return d

    @property
    def run_name(self) -> str:
        """Run directory name: the collider's prefix (none for FCC-ee), the three
        parameters, then the first 6 characters of the hash (so designs that round to the
        same name stay apart), e.g. r13.70mm_mat0.330pctX0_res3.00um_1f58ca."""
        bib = f"bib-{self.bib_proxy}_" if self.bib_proxy else ""
        return (f"{self.config.run_prefix}r{self.inner_radius_mm:.2f}mm_"
                f"mat{self.material_x0_percent:.3f}pctX0_"
                f"res{self.hit_resolution_um:.2f}um_{bib}{self.hash[:6]}")

    @property
    def hash(self) -> str:
        """Stable identifier: the three parameters, plus the collider unless FCC-ee."""
        key = {k: round(float(v), 6) for k, v in self.parameters().items()}
        if self.collider != colliders.DEFAULT:
            key["collider"] = self.collider
        if self.bib_proxy:
            key["bib_proxy"] = self.bib_proxy
        text = json.dumps(key, sort_keys=True)
        return hashlib.sha256(text.encode()).hexdigest()[:12]


def baseline(collider: str = colliders.DEFAULT) -> Design:
    """The collider's reference detector, in design units."""
    return Design(**colliders.get(collider).baseline, collider=collider)


# The stock IDEA card's innermost layer (r = 0.0137 m, w = 0.000309 m of
# silicon, 3e-06 m resolution) expressed in design units.
BASELINE = baseline("fcc-ee")


def card_values(design: Design) -> dict[str, str]:
    """Card text for each placeholder, converted to the card's SI units."""
    si = {
        "inner_radius_mm": design.inner_radius_mm / 1e3,
        "material_x0_percent": design.material_x0_percent / 100 * design.config.silicon_x0_m,
        "hit_resolution_um": design.hit_resolution_um / 1e6,
    }
    return {name: CARD_FORMAT.format(value) for name, value in si.items()}


def render_card(design: Design, template: Path | None, output: Path) -> Path:
    """Fill the @@name@@ placeholders of a card template and write the card.

    template=None uses the design's collider template (design.config.template).
    """
    template = Path(template) if template is not None else design.config.template
    text = template.read_text()
    values = card_values(design)
    for name in PARAMS:
        placeholder = f"@@{name}@@"
        if placeholder not in text:
            raise ValueError(f"{template} has no placeholder {placeholder}")
        text = text.replace(placeholder, values[name])
    if "@@" in text:
        raise ValueError(f"{template} has placeholders that Design does not fill")
    if design.bib_proxy:
        text = apply_bib_proxy(text, _maia.bib_track_keep(design.inner_radius_mm, design.bib_proxy))
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(text)
    return output


# BIB proxy card edit. The loss is a Delphes Efficiency module on the smeared tracks, right
# after TrackSmearing, followed by a reseed with the tag that TrackSmearing (detopt's
# TrackCovarianceCRN) itself uses for the modules after it (kAfterTracks in
# delphes/DetoptCRN.cc). So, for the same seed:
#   - every track is smeared exactly as without the proxy (removing tracks before the
#     smearing would shift the per-track random numbers, which are keyed on track order);
#   - each smeared track gets the same uniform number in every design, so a design that
#     keeps fewer tracks keeps a subset of another's;
#   - every module after it draws the same numbers as in the card without the proxy.
# The reseed module needs the CRN cards (simulate.crn_card), as every detopt run uses.
BIB_PROXY_MODULE = "BIBTrackLoss"
BIB_PROXY_RESEED = "DetoptReseedAfterBIB"
BIB_PROXY_RESEED_TAG = -2  # kAfterTracks in delphes/DetoptCRN.cc


def apply_bib_proxy(text: str, keep: dict[str, float]) -> str:
    """Insert the BIB track-loss module after TrackSmearing: it keeps a track with
    probability keep["barrel"] if its momentum has pT/p >= BIB_SIN_THETA_BARREL and
    keep["endcap"] otherwise (see colliders/muon_collider.py for why not eta)."""
    barrel = (f"pt >= {CARD_FORMAT.format(_maia.BIB_SIN_THETA_BARREL)} * "
              f"sqrt(energy*energy - {CARD_FORMAT.format(_maia.PION_MASS_GEV ** 2)})")
    endcap = barrel.replace(">=", "<", 1)
    formula = (f"({barrel}) * ({CARD_FORMAT.format(keep['barrel'])}) + "
               f"({endcap}) * ({CARD_FORMAT.format(keep['endcap'])})")
    edits = [
        (re.compile(r"(\n([ \t]+)TrackSmearing\n)"),
         lambda m: f"{m.group(1)}{m.group(2)}{BIB_PROXY_MODULE}\n{m.group(2)}{BIB_PROXY_RESEED}\n"),
        (re.compile(r"(module Merger TrackMerger \{.*?add InputArray )TrackSmearing/tracks", re.S),
         lambda m: f"{m.group(1)}{BIB_PROXY_MODULE}/tracks"),
    ]
    for pattern, new in edits:
        text, n = pattern.subn(new, text, count=1)
        if n != 1:
            raise ValueError(f"apply_bib_proxy: card does not match {pattern.pattern!r}")
    if "TrackSmearing/tracks" in text:  # only the new module (appended below) may read it
        raise ValueError("apply_bib_proxy: TrackSmearing/tracks has other readers")
    return text + f"""
# detopt BIB proxy (detopt/colliders/muon_collider.py): track loss from beam-induced background
module Efficiency {BIB_PROXY_MODULE} {{
    set InputArray TrackSmearing/tracks
    set OutputArray tracks
    set EfficiencyFormula {{ {formula} }}
}}

module DetoptReseed {BIB_PROXY_RESEED} {{
  set Tag {BIB_PROXY_RESEED_TAG}
}}
"""
