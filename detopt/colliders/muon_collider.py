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
