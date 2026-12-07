"""Muon collider (10 TeV), MAIA: bounds and baseline of the innermost vertex layer.

The three parameters describe the innermost barrel layer of the MAIA vertex detector, a
double layer (k4geo MAIA_v0, Vertex_o2_v06_01: two sensor planes 2.05 mm apart). In
``cards/maia_template.tcl`` it is the pair of ``VXDB0`` lines of the TrackCovariance
geometry; both planes get the same material and resolution, and the outer plane follows
the inner one at +2.05 mm. All other layers stay as built from k4geo MAIA_v0 (see
cards/README.md).

- inner_radius_mm: radius of the inner plane of the double layer
- material_x0_percent: material of each of the two planes (support + sensor), % X0 at
  normal incidence, averaged over phi (stave overlaps included)
- hit_resolution_um: single-hit resolution of each plane, both directions
"""

from __future__ import annotations

import math
from pathlib import Path

NAME = "muon-collider"
DETECTOR = "MAIA"
TEMPLATE = Path(__file__).resolve().parents[2] / "cards" / "maia_template.tcl"
RUN_PREFIX = "mucoll_"

# Silicon radiation length kept fixed in cards/maia_template.tcl (as for IDEA), in metres.
# Every element of the MAIA table is written as a silicon-equivalent thickness.
SILICON_X0_M = 0.0937

# Sources (read directly; local copies in /global/cfs/cdirs/atlas/mironova/detector_opt/refs/):
#
#   [MAIA]    MAIA detector concept, arXiv:2502.00181 (v2 for the layout: Tables 1-2;
#             v1 Figs. 14a, 15a for the no-BIB resolutions)
#   [k4geo]   k4geo 00-27 (mucoll-sim v3.2), MuColl/MAIA/compact/MAIA_v0: Vertex_o2_v06_01,
#             Beampipe_o1_v01_02; also MuSIC_v2/v3 and MuColl_v1.x for earlier layouts
#   [scan]    cards/maia_v0_material.json: phi-averaged material of k4geo MAIA_v0
#             (fullsim/maia_material.py)
#   [MAIACfg] MAIAConfig at the mucoll-benchmarks v3.2 tag, TrackerDigi/tracking_vertex.py
#   [IDEA], [CE65], [FASTPIX]: as in fcc_ee.py
#
# Baseline (MAIA_v0):
#   - inner_radius_mm = 30.0: VertexBarrel_r1 = 30 mm [k4geo]; "3.0 cm" [MAIA Table 1].
#     The sensor plane sits 0.14 mm further out (support first); neglected.
#   - material_x0_percent = 0.2127: mean of the two planes of the double layer, 0.2195 and
#     0.2058 % X0 [scan]; nominally 140 um Si support + 50 um Si sensor = 0.203 % X0
#     [k4geo], plus stave overlaps.
#   - hit_resolution_um = 5.0: "5 um x 5 um" [MAIA Table 2]; ResolutionU = ResolutionV =
#     0.005 mm in the digitiser [MAIACfg].
#
# inner_radius_mm: 26 to 40 mm (widened from 29-31 mm on request, 2026-12-02)
#   - Lower: 26 mm, MAIA beam pipe outer radius 24 mm (Beampipe_outer_radius) [k4geo] plus
#     the 2 mm insertion clearance IDEA uses [IDEA p.8]; the MAIA vertex endcap disks already
#     start at 25 mm [k4geo, MAIA Table 1]. MAIA's innermost layer at 30 mm already sees
#     ~30000 hits/cm2 per bunch crossing of BIB, and 25 x 25 um2 pixels with 30 ps timing are
#     needed for 1 % occupancy [MAIA III.1]; occupancy rises steeply at smaller radius
#     [MAIA Fig. 7] and is not studied below 30 mm.
#   - Upper: 40 mm, no reference design. Judgement: the double layer and its tilted staves
#     reach about r + 3.4 mm, which leaves about 8 mm to layer 2 at 51 mm [k4geo]; larger
#     radii trade impact-parameter resolution for occupancy.
#   - Reference designs inside the range: 29 mm, the first vertex layer of the 10 TeV MuSIC
#     concept (MuSIC_v2, v3) [k4geo]; 30 mm, MAIA and the 3 TeV MuColl_v1.x designs [k4geo];
#     31 mm, CLIC_o3_v14 (VertexBarrel_r1 = 3.1 cm) [k4geo], the CLIC detector from which
#     the muon collider trackers were derived [MAIA III.1].
#
# material_x0_percent: 0.075 to 0.352 % X0 per plane
#   - Lower: ultra-light (curved, ITS3-like) option, about 0.075 % X0 per layer [IDEA p.11],
#     as for FCC-ee. A bare 50 um sensor alone is 0.053 % X0 [k4geo].
#   - Upper: 0.352 % X0, the per-plane material of the MAIA vertex endcap disks (280 um Si
#     support + 50 um sensor; k4geo comment "+50% more material budget as in CLIC VTX")
#     [k4geo, scan].
#
# hit_resolution_um: 2.0 to 7.2 um
#   - Lower: best measured MAPS resolutions, < 2 um at 15 um pitch [CE65 p.6], 1.89 um
#     at 10 um pitch [FASTPIX p.10]. Neither sensor has the 30 ps timing MAIA asks for.
#   - Upper: 7.2 um = 25 um / sqrt(12), binary readout of MAIA's 25 um pitch [MAIA Table 2].
BOUNDS = {
    "inner_radius_mm": (26.0, 40.0),
    "material_x0_percent": (0.075, 0.352),
    "hit_resolution_um": (2.0, 7.2),
}

# No beyond-baseline range for the muon collider: EXTENDED_BOUNDS = BOUNDS.
EXTENDED_BOUNDS = dict(BOUNDS)

BASELINE = {
    "inner_radius_mm": 30.0,
    "material_x0_percent": 0.2127,
    "hit_resolution_um": 5.0,
}

# Fixed offset of the outer plane of the double layer (sensor to sensor), metres:
# VertexBarrel_Sensitive_Thickness + VertexBarrel_DoubleLayer_Gap = 0.05 + 2.0 mm [k4geo].
DOUBLE_LAYER_OFFSET_M = 0.00205


# --- Beam-induced background (BIB) proxy for the fast chain --------------------------------
# Delphes has no BIB. This proxy adds the one BIB effect MAIA reports at track level, a loss of
# track efficiency, and scales it with the BIB hit density of the innermost layer at the
# design's radius. It is a feasibility estimate, not a simulation (docs/muon_collider.md).
#
# Calibration at the baseline radius (30 mm), [MAIA] v1 Sec. V.1, single muons, after track
# cleaning; same events with and without BIB overlay:
#   - barrel (40 deg < theta < 140 deg): 99.6 % without BIB, 96.3 % with BIB;
#   - endcap: 89.7 % without, 70.5 % with.
#   Relative loss: 1 - 96.3/99.6 = 3.31 % (barrel), 1 - 70.5/89.7 = 21.4 % (endcap).
# What it leaves out, also from [MAIA] v1 Sec. V.1: the impact-parameter resolution "is
# unaffected by the presence of BIB" (the Gaussian cores of Figs. 15a/15b agree within
# 1.00 +- 0.02 over 0-1000 GeV, scripts/maia_paper_points.py), so the proxy does not smear.
# Fake tracks (mostly pT < 1 GeV, large d0, <= 5 hits) are removed by the cleaning cuts in
# [MAIA] and are not modelled.
#
# Scaling with radius (ASSUMPTIONS):
#   - the whole loss scales linearly with the in-window BIB hit density of the innermost
#     layer (the maximal radius dependence: other layers' share would not move);
#   - loss(R) = loss(30 mm) * D(R) / D(30 mm), capped at 1;
#   - D(R)/D(30 mm) from our BIB_v9 SimHit study (scripts/mucoll_bib_hit_density.py,
#     scripts/mucoll_bib_primary_flux.py; docs/muon_collider_feasibility.md), two models:
#       "powerlaw": (R/30.165 mm)^-1.94, the fit to the VXD barrel layers at 30-102 mm;
#       "flux":     the primary-flux model (straight photons, e+- helices in 5 T), which
#                   adds the e+- from the beam-pipe surface (24 mm) at small radii.
#   - The density is taken at the sensor plane, 0.165 mm outside the design radius
#     (30.0 mm -> 30.165 mm, the layer the density was measured on).
# Barrel: 40 deg < theta < 140 deg of the track momentum, i.e. pT/p >= sin(40 deg). The Delphes
# formula gets the track's pT and energy, so p = sqrt(E^2 - m_pi^2) (pion mass for every track:
# for p > 0.5 GeV the error on sin(theta) is below 0.1 % for e and mu). Its "eta" cannot be used:
# Delphes' Efficiency module takes eta from the track's exit position, which for tracks that
# curl out through the endcap (pT below about 1.1 GeV in 5 T) is not the momentum direction, and
# its ctgTheta variable does not parse in this release ("eta" inside it is substituted first).
BIB_SIN_THETA_BARREL = math.sin(math.radians(40.0))
PION_MASS_GEV = 0.13957
BIB_LOSS_AT_BASELINE = {"barrel": 1 - 96.3 / 99.6, "endcap": 1 - 70.5 / 89.7}
BIB_SENSOR_OFFSET_MM = 0.165
BIB_POWER_LAW_N = 1.94
BIB_REFERENCE_RADIUS_MM = 30.165
# Primary-flux model, D(R)/D(30.165 mm), from outputs/mucoll_bib_hit_density/
# extrapolation_model.json (model_ratio_to_30mm).
BIB_FLUX_MODEL_RATIO = {
    24.5: 4.0586, 25.0: 2.3398, 26.0: 1.6990, 27.0: 1.4757, 28.0: 1.1996, 29.0: 1.1450,
    30.165: 1.0, 32.215: 0.8201, 34.0: 0.7022, 37.0: 0.6261, 40.0: 0.5097, 51.165: 0.3398,
}
BIB_PROXIES = ("powerlaw", "flux")


def bib_density_ratio(inner_radius_mm: float, model: str) -> float:
    """D(R)/D(30 mm) of the innermost layer's in-window BIB hit density (see above)."""
    r = inner_radius_mm + BIB_SENSOR_OFFSET_MM
    if model == "powerlaw":
        return (r / BIB_REFERENCE_RADIUS_MM) ** -BIB_POWER_LAW_N
    if model == "flux":
        radii = sorted(BIB_FLUX_MODEL_RATIO)
        if not radii[0] <= r <= radii[-1]:
            raise ValueError(f"flux model covers {radii[0]}-{radii[-1]} mm, not {r} mm")
        for lo, hi in zip(radii, radii[1:]):
            if lo <= r <= hi:
                f = (math.log(r) - math.log(lo)) / (math.log(hi) - math.log(lo))
                return math.exp((1 - f) * math.log(BIB_FLUX_MODEL_RATIO[lo])
                                + f * math.log(BIB_FLUX_MODEL_RATIO[hi]))
    raise ValueError(f"unknown BIB proxy {model!r}; known: {', '.join(BIB_PROXIES)}")


def bib_track_keep(inner_radius_mm: float, model: str) -> dict[str, float]:
    """Fraction of tracks the BIB proxy keeps, barrel and endcap, at this radius."""
    ratio = bib_density_ratio(inner_radius_mm, model)
    return {region: max(0.0, 1.0 - loss * ratio) for region, loss in BIB_LOSS_AT_BASELINE.items()}
