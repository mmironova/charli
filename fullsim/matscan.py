#!/usr/bin/env python3
"""Group DD4hep materialScan output into material elements (layers, disks, supports).

materialScan (DD4hep) prints one row per straight-line segment: the row's first
material fills the segment, which ends at the printed end point, and the integrated
X0 column is cumulative. This script merges consecutive non-air segments into one
element unless an air (or vacuum) gap longer than --gap separates them, and prints
each element's position along the scan coordinate and its x/X0.

    python3 fullsim/matscan.py SCAN.txt [--coord r|z] [--gap CM] [--json OUT]

The MAIA TrackCovariance geometry (cards/maia_template.tcl) was built from scans of
k4geo MAIA_v0 (mucoll-sim v3.2, k4geo 00-27) made with ./run-mucoll.sh materialScan;
see cards/README.md.
"""

import argparse
import json
import math
import re
import sys

ROW = re.compile(
    r"^\s*\|\s+\d+\s+(\S+)\s+->\s+(\S+)\s+([\d.]+)\s+([\d.]+)\s+([\d.]+)\s+([\d.e+-]+)\s+([\d.e+-]+)"
    r"\s+([\d.]+)\s+([\d.]+)\s+([\d.]+)\s+([\d.]+)\s+\(\s*([-\d.]+),\s*([-\d.]+),\s*([-\d.]+)\)")
EMPTY = {"Air", "beam", "Vacuum", "vacuum", "Galactic"}


def segments(path):
    """(material, thickness_cm, x/X0, end point) for every segment, in order.

    A row's material properties (Z, A, density, X0) are those of the material after the
    arrow, while its thickness belongs to the material before it; x/X0 is therefore taken
    from the difference of the cumulative integrated-X0 column.
    """
    out, previous = [], 0.0
    for line in open(path):
        m = ROW.match(line)
        if not m:
            continue
        integrated = float(m.group(10))
        end = tuple(float(m.group(i)) for i in (12, 13, 14))
        out.append((m.group(1), float(m.group(8)), integrated - previous, end))
        previous = integrated
    return out


def coordinate(point, coord):
    x, y, z = point
    return math.hypot(x, y) if coord == "r" else z


def elements(segs, coord, gap):
    groups, cur, air = [], None, 0.0
    for mat, thick, frac, end in segs:
        pos_end = coordinate(end, coord)
        if mat in EMPTY:
            air += thick
            continue
        if cur is not None and air <= gap:
            cur["x_over_x0"] += frac
            cur["end"] = pos_end
            cur["materials"][mat] = cur["materials"].get(mat, 0.0) + frac
        else:
            if cur is not None:
                groups.append(cur)
            cur = {"start": pos_end - thick, "end": pos_end, "x_over_x0": frac, "materials": {mat: frac}}
        air = 0.0
    if cur is not None:
        groups.append(cur)
    return groups


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("scan")
    ap.add_argument("--coord", choices=("r", "z"), default="r")
    ap.add_argument("--gap", type=float, default=0.1, help="air gap (cm) that separates elements")
    ap.add_argument("--json")
    a = ap.parse_args()
    groups = elements(segments(a.scan), a.coord, a.gap)
    total = 0.0
    for g in groups:
        total += g["x_over_x0"]
        mats = ", ".join(f"{k} {100 * v:.3f}" for k, v in sorted(g["materials"].items(), key=lambda kv: -kv[1])[:4])
        print(f"{a.coord} {g['start']:8.3f} - {g['end']:8.3f} cm   x/X0 = {100 * g['x_over_x0']:7.4f} %   [{mats}]")
    print(f"total x/X0 = {100 * total:.4f} %", file=sys.stderr)
    if a.json:
        json.dump(groups, open(a.json, "w"), indent=1)


if __name__ == "__main__":
    main()
