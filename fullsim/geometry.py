#!/usr/bin/env python3
"""IDEA o1_v03 full-simulation geometry for a design point (k4geo, tracker only).

    ./run.sh python fullsim/geometry.py OUT_DIR RADIUS_MM DENSITY_SCALE

Copies k4geo's FCCee/IDEA/compact/IDEA_o1_v03 and FCCee/MDI into OUT_DIR and changes only
the innermost vertex barrel layer (flat ARCADIA staves, nInnerVertexLayers = 3), the layer
the Delphes design parameters describe (cards/idea_template.tcl, first VTXLOW line):

- radius: VTXIB_r_min_layer (DectDimensions; only layer 1 uses it, layers 2 and 3 stay at
  23.7 and 34 mm). The number of layer-1 staves scales with the radius (15 at 13.7 mm,
  rounded up) so the layer keeps its phi coverage.
- material: every non-silicon component of the layer-1 stave (VTXIBStave1: glue, carbon
  fibre, Rohacell holder, Kapton/Al flex, end-of-stave hybrid) gets a copy of its material
  with the density multiplied by DENSITY_SCALE. Thicknesses (and so all positions) are
  unchanged, so a heavier layer cannot overlap layer 2. The 50 um sensor is kept.
- hit resolution is not geometry: it is applied when the hits are smeared (fullsim/fit.py).

Writes OUT_DIR/FCCee/IDEA/compact/IDEA_o1_v03/IDEA_o1_v03_tracker.xml (beam pipe, vertex,
drift chamber, silicon wrapper, solenoid field; no calorimeters or muon system) and prints
its path.
"""

import math
import os
import re
import shutil
import sys
from pathlib import Path

BASE_RADIUS_MM = 13.7
BASE_L1_STAVES = 15
DROP = ("LumiCal_o1_v01.xml", "Solenoid_o1_v01.xml", "EndPlateAbsorber_o1_v01.xml",
        "Preshower_o1_v01.xml", "FiberDualReadoutCalo_o1_v01.xml", "MuonSystem_o1_v01.xml")


def _set_constant(text: str, name: str, value: str) -> str:
    new, n = re.subn(rf'(<constant name="{name}"\s+value=")[^"]*(")', rf"\g<1>{value}\g<2>", text)
    if n != 1:
        raise RuntimeError(f"constant {name} found {n} times")
    return new


def build(out: Path, radius_mm: float, density_scale: float) -> Path:
    k4geo = Path(os.environ["K4GEO"])
    out = Path(out)
    for sub in ("FCCee/IDEA/compact/IDEA_o1_v03", "FCCee/MDI"):
        dst = out / sub
        if dst.exists():
            shutil.rmtree(dst)
        shutil.copytree(k4geo / sub, dst)
    idea = out / "FCCee/IDEA/compact/IDEA_o1_v03"

    dims = idea / "DectDimensions_IDEA_o1_v03.xml"
    dims.write_text(_set_constant(dims.read_text(), "VTXIB_r_min_layer", f"{radius_mm}*mm"))

    vtx = idea / "VertexComplete_IDEA_o1_v03.xml"
    text = vtx.read_text()
    if not re.search(r'<constant name="nInnerVertexLayers" value="3"/>', text):
        raise RuntimeError("expected the flat 3-layer inner vertex (nInnerVertexLayers = 3)")
    n_staves = math.ceil(BASE_L1_STAVES * radius_mm / BASE_RADIUS_MM - 1e-9)
    text = _set_constant(text, "VTXIB_L1_Staves", str(n_staves))
    start = text.index('<stave name="VTXIBStave1"')
    end = text.index("</stave>", start)
    stave = text[start:end]
    used = sorted(set(re.findall(r'material="([^"]+)"', stave)) - {"Silicon"})
    for m in used:
        stave = stave.replace(f'material="{m}"', f'material="{m}_L1"')
    vtx.write_text(text[:start] + stave + text[end:])

    mats = idea / "materials_o1_v03.xml"
    mtext = mats.read_text()
    extra = []
    for m in used:
        if m == "Al":  # an element-material: give it an explicit definition
            extra.append(f'  <material name="Al_L1"><D value="{2.699 * density_scale:.6g}" unit="g/cm3"/>'
                         f'<composite n="1" ref="Al"/></material>')
            continue
        mm = re.search(rf'<material name="{m}"[^>]*>.*?</material>', mtext, re.S)
        if not mm:
            raise RuntimeError(f"material {m} not in {mats.name}")
        block = mm.group(0).replace(f'name="{m}"', f'name="{m}_L1"', 1)
        dm = re.search(r'(<D\b[^>]*\bvalue=")([0-9.eE+-]+)(")', block)
        block = block[:dm.start()] + dm.group(1) + f"{float(dm.group(2)) * density_scale:.6g}" + dm.group(3) + block[dm.end():]
        extra.append("  " + block)
    close = mtext.rindex("</materials>")
    mats.write_text(mtext[:close] + "\n".join(extra) + "\n" + mtext[close:])

    top = idea / "IDEA_o1_v03.xml"
    ttext = top.read_text()
    for f in DROP:
        ttext, n = re.subn(rf'\s*<include ref="{re.escape(f)}"\s*/>', "", ttext)
        if n != 1:
            raise RuntimeError(f"include {f} found {n} times")
    tracker = idea / "IDEA_o1_v03_tracker.xml"
    tracker.write_text(ttext)
    (out / "design.txt").write_text(f"radius_mm {radius_mm}\ndensity_scale {density_scale}\n"
                                    f"l1_staves {n_staves}\nscaled_materials {' '.join(used)}\n")
    return tracker


if __name__ == "__main__":
    print(build(Path(sys.argv[1]), float(sys.argv[2]), float(sys.argv[3])))
