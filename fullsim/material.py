#!/usr/bin/env python3
"""Material of the innermost vertex layer in a full-simulation geometry, as x/X0 in %.

    ./run.sh python fullsim/material.py COMPACT_XML RADIUS_MM

Average over straight radial rays from the beam line at theta = 90 degrees (phi in 0.25
degree steps, z in -80..80 mm, inside the 96.5 mm half-length of layer 1) of the material
between RADIUS_MM - 0.5 mm and RADIUS_MM + 6 mm (the stave, glue, support, flex and
Rohacell holder; layer 2 is at 23.7 mm). Splits silicon from the rest, and prints the
beam pipe's x/X0 too. Same quantity as the Delphes card's w/X0 for that layer (normal
incidence, averaged over phi including stave overlaps).
"""

import json
import sys

import numpy as np


def scan(compact: str, radius_mm: float) -> dict:
    import dd4hep  # noqa: PLC0415
    import ROOT  # noqa: PLC0415

    ROOT.gSystem.Load("libDDRec")
    DDRec = ROOT.dd4hep.rec

    det = dd4hep.Detector.getInstance()
    det.fromXML(compact)
    mgr = DDRec.MaterialManager(det.worldVolume())
    cm = 0.1  # dd4hep length unit is cm; inputs here are mm
    r0, r1 = (radius_mm - 0.5) * cm, (radius_mm + 6.0) * cm
    tot, si, pipe = [], [], []
    for z in np.linspace(-80, 80, 9) * cm:
        for phi in np.radians(np.arange(0, 360, 0.25)):
            c, s = np.cos(phi), np.sin(phi)
            a = DDRec.Vector3D(r0 * c, r0 * s, z)
            b = DDRec.Vector3D(r1 * c, r1 * s, z)
            x = xs = 0.0
            for mat, length in mgr.materialsBetween(a, b):
                f = length / mat.radLength()
                x += f
                if mat.name() == "Silicon":
                    xs += f
            tot.append(x); si.append(xs)
        p = mgr.materialsBetween(DDRec.Vector3D(0, 0, z), DDRec.Vector3D(r0, 0, z))
        pipe.append(sum(length / m.radLength() for m, length in p))
    return {"radius_mm": radius_mm, "x0_percent": 100 * float(np.mean(tot)),
            "x0_percent_silicon": 100 * float(np.mean(si)),
            "x0_percent_other": 100 * float(np.mean(tot) - np.mean(si)),
            "x0_percent_rms_over_phi": 100 * float(np.std(tot)),
            "beampipe_x0_percent": 100 * float(np.mean(pipe))}


if __name__ == "__main__":
    print(json.dumps(scan(sys.argv[1], float(sys.argv[2]))))
