#!/usr/bin/env python3
"""Build cards/maia_template.tcl from the stock Delphes muon collider card.

    python3 scripts/make_maia_card.py [--check]

Inputs:
  cards/delphes_card_MuonColliderDet.stock.tcl  Delphes muon collider card, unchanged copy
                                                from Key4hep 2026-04-08
  cards/maia_v0_material.json                   material of every MAIA_v0 tracker element
                                                (fullsim/maia_material.py)

Changes to the stock card (everything else is untouched):
  1. Solenoid field 4 T -> 5 T (MAIA), as one variable B used by every module, and the
     field region of the propagators set to MAIA's (coil mid-radius 1.678 m, |z| 2.307 m).
  2. The parametrised pT smearing (Charged hadron / Electron / Muon MomentumSmearing) is
     replaced by Delphes TrackCovariance with the MAIA tracker geometry: full 5-parameter
     track covariance (d0, z0, phi, pT, cot theta) from the layer positions, material and
     resolutions, as in the IDEA card. Tracks are merged before (TrackMergerPre) and the
     smeared muons are picked out after (MuonTrackFilter) for the muon-ID modules.
  3. The innermost vertex barrel (double) layer carries the three detopt placeholders.
  4. The card's 'source MuonCollider/...' includes (jets, flavour, b- and tau-tagging) are
     inlined from cards/MuonCollider/ (not installed with Key4hep's Delphes).
  5. Tracking acceptance |eta| < 2.43 (theta > 10.1 deg) instead of the stock 2.5 in the three
     tracking-efficiency modules: the MAIA nozzles cover theta < 10 deg (|eta| > 2.44), and
     tracks below 10.05 deg can cross the GRIDFIX pseudo-layer, where TrackCovariance can return
     NaN parameters (seen for a displaced muon at 9.98 deg).
The forward muons (|eta| > 2.5, ForwardMuonMomentumSmearing) keep their 10 % smearing.

--check exits non-zero if cards/maia_template.tcl differs from what this script builds.
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO))
from detopt.colliders import muon_collider  # noqa: E402

STOCK = REPO / "cards" / "delphes_card_MuonColliderDet.stock.tcl"
MATERIAL = REPO / "cards" / "maia_v0_material.json"
OUT = REPO / "cards" / "maia_template.tcl"

# Delphes commit whose cards/delphes_card_MuonColliderDet.tcl is byte-identical to the
# Key4hep 2026-04-08 copy (md5 8aa54d5694c5289a0238cf9192558f93); cards/MuonCollider/*.tcl
# were taken from it.
DELPHES_COMMIT = "7e6c20109363ee481eab9a2031857099f2d57d53"

X0 = muon_collider.SILICON_X0_M
FIELD_T = 5.0
FIELD_RADIUS_M = 1.678     # Solenoid_inner_radius + vacuum tank + coil/2 (Field_Solenoid_Analytic_5T)
FIELD_HALF_LENGTH_M = 2.307  # zmax = ECalEndcap_min_z
# Measurement: (rphi resolution, z (barrel) or R (disk) resolution), m. MAIA Table 2 and
# MAIAConfig TrackerDigi (ResolutionU, ResolutionV).
RESOLUTION = {"vxd": (5e-6, 5e-6), "trk": (7e-6, 9e-5)}
TEMPLATED = ("VXDB0A", "VXDB0B")
TRACKING_ETA_MAX = 2.43  # theta > 10.1 deg; MAIA nozzle edge 10 deg = |eta| 2.44
GRIDFIX_Z_M, GRIDFIX_R_M = 0.001, 0.000177  # tan(10.05 deg) * 1 mm = 0.1772 mm


def fmt(x: float) -> str:
    return f"{x:.6g}"


def line(kind: int, label: str, lo: float, hi: float, pos: float, x_over_x0: float,
         meas: str | None) -> str:
    w = x_over_x0 * X0
    if meas is None:
        tail = "0 0 0 0 0 0"
    else:
        su, sl = RESOLUTION[meas]
        tail = f"2 0 1.5708 {fmt(su)} {fmt(sl)} 1"
    return f"      {kind} {label} {fmt(lo)} {fmt(hi)} {fmt(pos)} {fmt(w)} {fmt(X0)} {tail}"


def geometry(material: dict) -> str:
    rows = {e["name"]: e for e in material["elements"]}
    barrel, disks = [], []
    for e in material["elements"]:
        name, pos = e["name"], e["position_cm"] / 100
        (r0, r1), (z0, z1) = [x / 100 for x in e["r_cm"]], [x / 100 for x in e["abs_z_cm"]]
        if name in TEMPLATED:
            continue
        if e["kind"] == "barrel":
            spans = [(-z1, z1)] if z0 == 0 else [(-z1, -z0), (z0, z1)]
            for lo, hi in spans:
                barrel.append(line(1, name, lo, hi, pos, e["x_over_x0"], e["measurement"]))
        else:
            for sign in (-1, 1):
                disks.append(line(2, name, r0, r1, sign * pos, e["x_over_x0"], e["measurement"]))
    # Innermost vertex barrel double layer: the design point (detopt.design).
    zmax = rows["VXDB0A"]["abs_z_cm"][1] / 100
    su = "@@hit_resolution_um@@"
    templated = [
        f"      1 VXDB0 {fmt(-zmax)} {fmt(zmax)} @@inner_radius_mm@@ @@material_x0_percent@@ "
        f"{fmt(X0)} 2 0 1.5708 {su} {su} 1",
        f"      1 VXDB0 {fmt(-zmax)} {fmt(zmax)} "
        f"[expr {{@@inner_radius_mm@@ + {fmt(muon_collider.DOUBLE_LAYER_OFFSET_M)}}}] "
        f"@@material_x0_percent@@ {fmt(X0)} 2 0 1.5708 {su} {su} 1",
    ]
    # Delphes workaround: TrackCovariance::Init computes covariances on a fixed grid
    # (SolGridCov: pT 0.1-50000 GeV, theta 10-90 deg) and aborts on a grid track with no
    # measurement at all (TMatrix of size 0 in SolTrack::CovCalc). In MAIA the pT = 0.1 and
    # 0.2 GeV tracks at theta = 10 deg loop inside the vertex volume without reaching any
    # sensor. This pseudo-layer gives them one measurement with no information (1 m
    # resolution, no material). It is a tiny disk at |z| = 1 mm, R < 0.177 mm: reached from
    # the origin only for theta < 10.05 deg, below the tracking acceptance (theta > 10.1 deg,
    # TRACKING_ETA_MAX), so no simulated track crosses it. The earlier version (|z| = 66 mm,
    # R < 11.7 mm) was crossed by displaced tracks at |eta| ~ 2.4 (B and K0 decays at |z| ~ 5 cm),
    # whose covariance then came out NaN and crashed the jet clustering (job 62489277).
    for sign in (-1, 1):
        disks.append(f"      2 GRIDFIX 0 {fmt(GRIDFIX_R_M)} {fmt(sign * GRIDFIX_Z_M)} 0 {fmt(X0)} 1 0 0 1 0 1")
    pipe = [l for l in barrel if " PIPE " in l]
    rest = [l for l in barrel if " PIPE " not in l]
    header = """
      # MAIA tracker, built by scripts/make_maia_card.py from k4geo MAIA_v0 (k4geo 00-27,
      # mucoll-sim v3.2) and its phi-averaged material (cards/maia_v0_material.json,
      # fullsim/maia_material.py). Every element is written as a silicon-equivalent
      # thickness: w = (x/X0 at normal incidence) * 0.0937 m, X0 = 0.0937 m.
      # Resolutions: vertex 5 um x 5 um, inner/outer tracker 7 um (r-phi) x 90 um (z, or R
      # on disks) (MAIA paper Table 2, MAIAConfig TrackerDigi).
      # This block is a double-quoted Tcl string: no square brackets or dollar signs in
      # these comments, Tcl would evaluate them.
      # Not included: the beam pipe cones and the conical beam pipe shell (they follow the
      # nozzle, at the 10 degree acceptance edge), the nozzles, cables beyond those listed.
      #
      # Layer type 1 = R (barrel) or 2 = z (forward/backward)
      # Layer label
      # Minimum dimension z for barrel or R for forward
      # Maximum dimension z for barrel or R for forward
      # R/z location of layer
      # Thickness (meters)
      # Radiation length (meters)
      # Number of measurements in layers (1D or 2D)
      # Stereo angle (rad) - 0(pi/2) = axial(z) layer - Upper side
      # Stereo angle (rad) - 0(pi/2) = axial(z) layer - Lower side
      # Resolution Upper side (meters) - 0 = no measurement
      # Resolution Lower side (meters) - 0 = no measurement
      # measurement flag = T, scattering only = F
      #
      # The two VXDB0 lines are the innermost vertex barrel double layer (detopt design
      # point): inner plane at the design radius, outer plane 2.05 mm further out.
      # GRIDFIX is not detector material: a 1 m resolution pseudo-measurement that keeps
      # TrackCovariance's initialisation grid from aborting (see make_maia_card.py).
"""
    return (header + "\n      # barrel  name  zmin  zmax  r  w (m)  X0  n_meas  th_up  th_down  reso_up  reso_down  flag\n\n"
            + "\n".join(pipe + templated + rest)
            + "\n\n      # forward  name  Rmin  Rmax  z  w (m)  X0  n_meas  th_up  th_down  reso_up  reso_down  flag\n\n"
            + "\n".join(disks) + "\n")


TRACKING_BLOCK = """########################################
# Track covariance (replaces the stock card's parametrised pT smearing)
########################################

module Merger TrackMergerPre {
# add InputArray InputArray
  add InputArray ChargedHadronTrackingEfficiency/chargedHadrons
  add InputArray ElectronTrackingEfficiency/electrons
  add InputArray MuonTrackingEfficiency/muons
  set OutputArray tracks
}

module TrackCovariance TrackSmearing {

    set InputArray TrackMergerPre/tracks
    set OutputArray tracks

    ## minimum number of hits to accept a track
    set NMinHits 6

    ## magnetic field
    set Bz $B

    ## scale factors (as in the IDEA card; not validated for MAIA)
    set ElectronScaleFactor  {1.25}

    ## Double-quoted (not braced) so that Tcl evaluates the [expr] of the double layer.
    set DetectorGeometry "
@@GEOMETRY@@
    "
}


"""

MUON_FILTER = """

##########################################
# Smeared muon tracks (for muon ID below)
##########################################

module PdgCodeFilter MuonTrackFilter {
    set InputArray TrackMerger/tracks
    set OutputArray muons
    set Invert true
    add PdgCode {13}
    add PdgCode {-13}
}
"""

HEADER = """#######################################
# detopt: MAIA (10 TeV muon collider) template, built by scripts/make_maia_card.py
# from delphes_card_MuonColliderDet.tcl (Key4hep 2026-04-08). Changes: 5 T field,
# TrackCovariance with the MAIA tracker instead of parametrised pT smearing, and the
# innermost vertex barrel layer templated (three placeholders, filled by detopt.design).
# See cards/README.md. Do not edit by hand: change the script and rerun it.
#######################################

# MAIA solenoid (k4geo MAIA_v0 Field_Solenoid_Analytic_5T): 5 T inside the coil.
set B {field}

"""


SOURCE_LINE = re.compile(r"^([ \t]*)source[ \t]+(\S+)[ \t]*$", re.M)


def inline_sources(text: str) -> str:
    """Replace every 'source X' by the text of cards/X, recursively.

    The stock card sources MuonCollider/*.tcl relative to the card's directory, and the
    Key4hep (and mucoll) Delphes installs do not ship that directory at all. Copies from
    Delphes commit DELPHES_COMMIT are in cards/MuonCollider/; inlining them makes the
    template self-contained, like the IDEA card.
    """
    def repl(m: re.Match) -> str:
        path = REPO / "cards" / m.group(2)
        body = inline_sources(path.read_text()).rstrip("\n")
        return f"{m.group(1)}# --- inlined from {m.group(2)} (Delphes {DELPHES_COMMIT[:10]}) ---\n{body}"
    return SOURCE_LINE.sub(repl, text)


def replace_once(text: str, old: str, new: str) -> str:
    if text.count(old) != 1:
        raise RuntimeError(f"expected exactly one {old!r} in the stock card")
    return text.replace(old, new)


def build() -> str:
    text = STOCK.read_text()
    material = json.loads(MATERIAL.read_text())

    # 1. Field: one variable, MAIA's field region for the propagators.
    text = HEADER.format(field=fmt(FIELD_T)) + text
    if text.count("set Bz 4.0") != 2:
        raise RuntimeError("expected two 'set Bz 4.0' in the stock card")
    text = text.replace("set Bz 4.0", "set Bz $B")
    text = replace_once(text, "    set Radius 1.5\n", f"    set Radius {fmt(FIELD_RADIUS_M)}\n")
    text = replace_once(text, "    set HalfLength 2.31\n", f"    set HalfLength {fmt(FIELD_HALF_LENGTH_M)}\n")
    text = replace_once(text, "  set RadiusMax 1.5\n", f"  set RadiusMax {fmt(FIELD_RADIUS_M)}\n")
    text = replace_once(text, "  set HalfLengthMax 2.31\n", f"  set HalfLengthMax {fmt(FIELD_HALF_LENGTH_M)}\n")

    # 2. Execution path and modules: TrackCovariance instead of MomentumSmearing.
    text = replace_once(
        text,
        "    ChargedHadronMomentumSmearing\n    ElectronMomentumSmearing\n    MuonMomentumSmearing\n"
        "    ForwardMuonMomentumSmearing\n\n    TrackMerger\n",
        "    TrackMergerPre\n    TrackSmearing\n    ForwardMuonMomentumSmearing\n\n"
        "    TrackMerger\n    MuonTrackFilter\n")
    start = text.index("########################################\n# Momentum resolution for charged tracks")
    end = text.index("###############################\n# Momentum resolution for muons\n"
                     "###############################\n\nmodule MomentumSmearing ForwardMuonMomentumSmearing")
    text = text[:start] + TRACKING_BLOCK.replace("@@GEOMETRY@@", geometry(material).rstrip("\n")) + text[end:]
    text = replace_once(
        text,
        "    add InputArray ChargedHadronMomentumSmearing/chargedHadrons\n"
        "    add InputArray ElectronMomentumSmearing/electrons\n"
        "    add InputArray MuonMomentumSmearing/muons\n    set OutputArray tracks\n}\n",
        "    add InputArray TrackSmearing/tracks\n    set OutputArray tracks\n}\n" + MUON_FILTER)
    if text.count("InputArray MuonMomentumSmearing/muons") != 2:
        raise RuntimeError("expected two uses of MuonMomentumSmearing/muons after the edits")
    text = text.replace("InputArray MuonMomentumSmearing/muons", "InputArray MuonTrackFilter/muons")
    for gone in ("ChargedHadronMomentumSmearing", "ElectronMomentumSmearing", " MuonMomentumSmearing"):
        if gone in text:
            raise RuntimeError(f"{gone} is still referenced")

    # 5. Tracking acceptance at the MAIA nozzle edge (see the module docstring).
    for module in ("ChargedHadronTrackingEfficiency", "ElectronTrackingEfficiency", "MuonTrackingEfficiency"):
        start = text.index(f"module Efficiency {module} {{")
        end = text.index("\n}\n", start)
        block = text[start:end]
        if block.count("2.5") != 3:
            raise RuntimeError(f"{module}: expected three 2.5 boundaries in the stock formula")
        text = text[:start] + block.replace("2.5", f"{fmt(TRACKING_ETA_MAX)}") + text[end:]

    # 4. Self-contained: inline the sourced jet/flavour/tau files.
    text = inline_sources(text)
    if SOURCE_LINE.search(text):
        raise RuntimeError("a 'source' line is left after inlining")
    return text


def main() -> None:
    text = build()
    if "--check" in sys.argv:
        if OUT.read_text() != text:
            sys.exit(f"{OUT} is out of date: run scripts/make_maia_card.py")
        print(f"{OUT} is up to date")
        return
    OUT.write_text(text)
    print("wrote", OUT)


if __name__ == "__main__":
    main()
