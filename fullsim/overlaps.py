#!/usr/bin/env python3
"""Geant4-free overlap check (ROOT TGeo) of the vertex detector in a compact file.

    ./run.sh python fullsim/overlaps.py COMPACT_XML [TOLERANCE_MM]

Checks the volume tree under the 'Vertex' detector (with sampling), prints each overlap and
exits non-zero if there is any.
"""

import sys


def main(compact: str, tol_mm: float = 0.001) -> int:
    import dd4hep  # noqa: PLC0415
    import ROOT  # noqa: PLC0415

    det = dd4hep.Detector.getInstance()
    det.fromXML(compact)
    vol = det.detector("Vertex").placement().volume()
    geo = ROOT.gGeoManager
    vol.CheckOverlaps(tol_mm * 0.1, "")          # boundaries
    vol.CheckOverlaps(tol_mm * 0.1, "s100000")   # sampling
    ov = geo.GetListOfOverlaps()
    n = ov.GetEntries()
    for i in range(n):
        o = ov.At(i)
        print(f"OVERLAP {o.GetName()} {o.GetTitle()} {o.GetOverlap() * 10:.4f} mm")
    print(f"{n} overlaps")
    return 1 if n else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1], *(float(a) for a in sys.argv[2:])))
