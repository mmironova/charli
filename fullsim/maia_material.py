#!/usr/bin/env python3
"""Average material of each MAIA tracker element, for the Delphes TrackCovariance geometry.

Run inside the muon collider image (k4geo MAIA_v0 from mucoll-sim v3.2, k4geo 00-27):

    ./run-mucoll.sh python -P fullsim/maia_material.py [OUT_JSON]

Every element of the TrackCovariance table (cards/maia_template.tcl) is a box in (r, |z|)
around one barrel cylinder or one disk of k4geo MAIA_v0. Straight rays from the IP are
traced through the full DD4hep geometry (dd4hep::rec::MaterialManager) on a grid in theta
and phi; each material segment is assigned to the element box that contains its midpoint,
and its x/X0 is converted to normal incidence (times sin(theta) for a barrel element,
|cos(theta)| for a disk). The element's material is the mean over all rays that cross its
nominal surface, so module overlaps, gaps between staves and inactive areas are averaged in.
Material outside every box (nozzle, beam pipe cones, the conical beam pipe shell) is reported
per theta in rays.per_theta (x_over_x0 = all tracker material along the ray,
unassigned_x_over_x0 = the part no element describes). For the 2026-12-02 table: about 3 %
of the total from 45 to 90 degrees, 6 % at 30, 11 % at 20, 16 % at 15, 29-46 % at 10-12.

Positions and extents come from the k4geo compact files (names in the table below) and from
the DDRec ZPlanarData / ZDiskPetalsData of the loaded geometry. Units: cm.
"""

from __future__ import annotations

import json
import math
import os
import sys
import time
from pathlib import Path

import ROOT  # noqa: F401
import dd4hep  # noqa: F401  (loads the DD4hep dictionaries into ROOT)
from ROOT import dd4hep as dd

OUT = Path(__file__).resolve().parent.parent / "cards" / "maia_v0_material.json"

# name, kind, nominal position (barrel: r, disk: |z|), box (r range, |z| range), measurement
# ("vxd" = 5 x 5 um pixels, "trk" = 7 x 90 um macro-pixels, None = passive), k4geo source.
B, D = "barrel", "disk"
ELEMENTS = [
    # Beam pipe: Be, r 2.3-2.4 cm, cylindrical up to Beampipe_wall_zjoint = 13.36 cm.
    ("PIPE", B, 2.35, (2.29, 2.42), (0.0, 13.36), None, "Beampipe_o1_v01_02 VertexInnerBe"),
    # Vertex barrel (Vertex_o2_v06_01): planar staves, 140 um Si support + 50 um Si sensor;
    # layer 0 is a double layer. Nominal r = sensor plane distance (DDRec ZPlanarData).
    ("VXDB0A", B, 3.0165, (2.98, 3.17), (0.0, 6.5), "vxd", "VertexBarrel layer 0 (double layer, inner)"),
    ("VXDB0B", B, 3.2215, (3.18, 3.38), (0.0, 6.5), "vxd", "VertexBarrel layer 1 (double layer, outer)"),
    ("VXDB1", B, 5.1165, (5.08, 5.33), (0.0, 6.5), "vxd", "VertexBarrel layer 2"),
    ("VXDB2", B, 7.4165, (7.38, 7.60), (0.0, 6.5), "vxd", "VertexBarrel layer 4"),
    ("VXDB3", B, 10.2165, (10.18, 10.36), (0.0, 6.5), "vxd", "VertexBarrel layer 6"),
    # Vertex support shell (BeampipeShell3, CF 0.3 mm at r 11.6 cm, |z| < 50 cm) and the
    # vertex cable tube (InnerTrackerVertexCable, Cu 0.067 mm at r 11.55 cm, 6.5 < |z| < 49.5).
    ("VXDSHELL", B, 11.6, (11.50, 11.70), (0.0, 6.5), None, "BeampipeShell3 (CF)"),
    ("VXDSHELLCU", B, 11.6, (11.50, 11.70), (6.5, 50.0), None, "BeampipeShell3 (CF) + VertexCableTube (Cu)"),
    # Inner tracker barrel (InnerTracker_o2_v07_01): modules, then CF support at r + 0.5 cm.
    ("ITB0", B, 12.7185, (12.40, 13.10), (0.0, 48.16), "trk", "InnerTrackerBarrel layer 0"),
    ("ITB0SUP", B, 13.22, (13.10, 13.40), (0.0, 48.16), None, "InnerTrackerBarrelSupport layer 1"),
    ("ITB1", B, 34.0185, (33.70, 34.43), (0.0, 48.16), "trk", "InnerTrackerBarrel layer 1"),
    ("ITB1SUP", B, 34.52, (34.43, 34.70), (0.0, 48.16), None, "InnerTrackerBarrelSupport layer 2"),
    ("ITB2", B, 55.4185, (55.00, 55.85), (0.0, 69.23), "trk", "InnerTrackerBarrel layer 2"),
    ("ITB2SUP", B, 55.92, (55.85, 56.10), (0.0, 69.23), None, "InnerTrackerBarrelSupport layer 3"),
    ("ITINTLK", B, 53.49, (53.30, 53.70), (50.16, 71.23), None, "InnerTrackerInterlink tube"),
    ("ITTUBE", B, 57.17, (56.90, 57.45), (0.0, 230.6), None, "InnerTrackerBarrelSupport layer 4 (outer tube)"),
    # Outer tracker barrel (OuterTracker_o2_v07_01) and its CF supports.
    ("OTB0", B, 82.4, (81.50, 82.85), (0.0, 126.42), "trk", "OuterTrackerBarrel layer 0"),
    ("OTB0SUP", B, 82.94, (82.85, 83.10), (0.0, 126.42), None, "OuterTrackerBarrelSupport layer 0"),
    ("OTB1", B, 115.3, (114.80, 116.10), (0.0, 126.42), "trk", "OuterTrackerBarrel layer 1"),
    ("OTB1SUP", B, 116.32, (116.10, 116.60), (0.0, 126.42), None, "OuterTrackerBarrelSupport layer 1"),
    ("OTB2SUP", B, 147.62, (147.40, 148.60), (0.0, 126.42), None, "OuterTrackerBarrelSupport layer 2"),
    ("OTB2", B, 149.15, (148.60, 149.97), (0.0, 126.42), "trk", "OuterTrackerBarrel layer 2"),
    # Vertex endcap: Cu cable disk (VertexVerticalCable, z 6.6 cm) and 4 double disks
    # (280 um Si support + 50 um Si sensor), rmin from DDRec ZDiskPetalsData, rmax 11.2 cm.
    ("VXDCABLE", D, 6.6, (3.0, 11.5), (6.55, 6.65), None, "VertexVerticalCable (Cu 0.02 mm)"),
    ("VXDD0A", D, 8.0, (2.5, 11.2), (7.95, 8.10), "vxd", "VertexEndcap layer 0"),
    ("VXDD0B", D, 8.433, (2.5, 11.2), (8.38, 8.50), "vxd", "VertexEndcap layer 1"),
    ("VXDD1A", D, 12.0, (3.1, 11.2), (11.95, 12.10), "vxd", "VertexEndcap layer 2"),
    ("VXDD1B", D, 12.433, (3.1, 11.2), (12.38, 12.50), "vxd", "VertexEndcap layer 3"),
    ("VXDD2A", D, 20.0, (3.8, 11.2), (19.95, 20.10), "vxd", "VertexEndcap layer 4"),
    ("VXDD2B", D, 20.433, (3.8, 11.2), (20.38, 20.50), "vxd", "VertexEndcap layer 5"),
    ("VXDD3A", D, 28.0, (5.3, 11.2), (27.95, 28.10), "vxd", "VertexEndcap layer 6"),
    ("VXDD3B", D, 28.433, (5.3, 11.2), (28.38, 28.50), "vxd", "VertexEndcap layer 7"),
    # End of the vertex volume (BeampipeShell2: Cu cable disk at z 49.5, CF disk at z 49.94).
    ("VXDENDCU", D, 49.5, (8.92, 11.5), (49.45, 49.60), None, "BeampipeShell2 layer 1 (Cu)"),
    ("VXDENDCF", D, 49.96, (8.92, 11.6), (49.85, 50.05), None, "BeampipeShell2 layer 0 (CF)"),
    # Inner tracker interlink disks at the barrel ends (InnerTrackerEndcapSupport layers 7-9).
    ("ITINTLKD0", D, 50.25, (12.7, 53.4), (50.10, 50.45), None, "InnerTrackerEndcapSupport layers 8, 9"),
    ("ITINTLKD1", D, 71.31, (53.6, 57.0), (71.15, 71.50), None, "InnerTrackerEndcapSupport layer 7"),
    # Inner tracker disks: rings staggered in z around the nominal z (ring zstart), r from
    # DDRec; the box runs up to the CF support disk 1 cm before or after each.
    ("ITD0", D, 52.1, (9.5, 42.72), (51.62, 53.30), "trk", "InnerTrackerEndcap layer 0"),
    ("ITD0SUP", D, 51.44, (9.5, 40.5), (51.30, 51.60), None, "InnerTrackerEndcapSupport layer 0"),
    ("ITD1", D, 80.5, (14.7, 55.47), (79.90, 81.68), "trk", "InnerTrackerEndcap layer 1"),
    ("ITD1SUP", D, 81.85, (14.7, 55.5), (81.70, 82.00), None, "InnerTrackerEndcapSupport layer 1"),
    ("ITD2", D, 109.0, (19.0, 55.24), (108.52, 110.20), "trk", "InnerTrackerEndcap layer 2"),
    ("ITD2SUP", D, 108.35, (19.0, 55.5), (108.20, 108.50), None, "InnerTrackerEndcapSupport layer 2"),
    ("ITD3", D, 137.4, (21.2, 55.93), (136.80, 138.58), "trk", "InnerTrackerEndcap layer 3"),
    ("ITD3SUP", D, 138.75, (21.3, 55.5), (138.60, 138.90), None, "InnerTrackerEndcapSupport layer 3"),
    ("ITD4", D, 165.8, (23.7, 55.41), (165.32, 167.00), "trk", "InnerTrackerEndcap layer 4"),
    ("ITD4SUP", D, 165.15, (23.7, 55.5), (165.00, 165.30), None, "InnerTrackerEndcapSupport layer 4"),
    ("ITD5", D, 194.3, (26.4, 55.09), (193.70, 195.48), "trk", "InnerTrackerEndcap layer 5"),
    ("ITD5SUP", D, 195.65, (26.5, 55.5), (195.50, 195.80), None, "InnerTrackerEndcapSupport layer 5"),
    ("ITD6", D, 218.7, (28.4, 55.58), (218.22, 219.90), "trk", "InnerTrackerEndcap layer 6"),
    ("ITD6SUP", D, 218.05, (28.4, 55.5), (217.90, 218.20), None, "InnerTrackerEndcapSupport layer 6"),
    # Outer tracker interlink disks at the barrel end (OuterTrackerEndcapSupport layers 4, 5).
    ("OTINTLKD", D, 128.5, (80.9, 149.97), (128.35, 128.70), None, "OuterTrackerEndcapSupport layers 4, 5"),
    # Outer tracker disks (r 61.75-143.02 cm) and their CF supports (r 58-143.02 cm).
    ("OTD0", D, 131.0, (61.75, 143.02), (130.30, 131.70), "trk", "OuterTrackerEndcap layer 0"),
    ("OTD0SUP", D, 132.05, (58.0, 143.02), (131.90, 132.20), None, "OuterTrackerEndcapSupport layer 0"),
    ("OTD1", D, 161.7, (61.75, 143.02), (161.00, 162.40), "trk", "OuterTrackerEndcap layer 1"),
    ("OTD1SUP", D, 160.75, (58.0, 143.02), (160.60, 160.90), None, "OuterTrackerEndcapSupport layer 1"),
    ("OTD2", D, 188.3, (61.75, 143.02), (187.60, 189.00), "trk", "OuterTrackerEndcap layer 2"),
    ("OTD2SUP", D, 189.35, (58.0, 143.02), (189.20, 189.50), None, "OuterTrackerEndcapSupport layer 2"),
    ("OTD3", D, 219.0, (61.75, 143.02), (218.30, 219.70), "trk", "OuterTrackerEndcap layer 3"),
    ("OTD3SUP", D, 218.05, (58.0, 143.02), (217.90, 218.20), None, "OuterTrackerEndcapSupport layer 3"),
]

# Rays: theta 10-170 deg (MAIA nozzle edge, |eta| = 2.44), phi over a full turn.
THETA_STEP_DEG = float(os.environ.get("MAIA_SCAN_THETA_STEP", "1.0"))
N_PHI = int(os.environ.get("MAIA_SCAN_NPHI", "72"))
R_END, Z_END = 149.97, 230.6  # tracker region (OuterTracker_outer_radius, InnerTracker_half_length)
EMPTY = {"Air", "beam", "Vacuum", "vacuum"}


def find(kind_r, z, elements):
    """Element whose box contains the point (r, |z|), or None."""
    r = kind_r
    for e in elements:
        (r0, r1), (z0, z1) = e[3], e[4]
        if r0 <= r <= r1 and z0 <= z <= z1:
            return e
    return None


def crosses(e, theta):
    """True if a straight ray from the IP at polar angle theta crosses e's nominal surface."""
    name, kind, pos, (r0, r1), (z0, z1) = e[:5]
    t = math.tan(theta)
    if kind == B:
        z = pos / t if abs(t) > 1e-12 else math.inf
        return z0 <= abs(z) <= z1
    r = pos * abs(t)
    return r0 <= r <= r1


def main() -> None:
    out = Path(sys.argv[1]) if len(sys.argv) > 1 else OUT
    det = dd.Detector.getInstance()
    det.fromXML(os.environ["MUCOLL_GEO"])
    mm = dd.rec.MaterialManager(det.world().volume())
    V = dd.rec.Vector3D
    sums = {e[0]: 0.0 for e in ELEMENTS}
    counts = {e[0]: 0 for e in ELEMENTS}
    materials = {e[0]: {} for e in ELEMENTS}
    rays = []
    t_start = time.monotonic()
    n_theta = int(round((170 - 10) / THETA_STEP_DEG)) + 1
    for it in range(n_theta):
        th_deg = 10 + it * THETA_STEP_DEG
        th = math.radians(th_deg)
        s_end = min(R_END / math.sin(th), Z_END / abs(math.cos(th)) if abs(math.cos(th)) > 1e-9 else math.inf)
        crossing = [e for e in ELEMENTS if crosses(e, th)]
        ray_total, ray_unassigned = 0.0, 0.0
        for ip in range(N_PHI):
            # Per-theta phase (golden ratio) so the phi grid never locks onto the stave symmetry.
            ph = 2 * math.pi * (ip + (it * 0.6180339887) % 1.0) / N_PHI
            d = (math.sin(th) * math.cos(ph), math.sin(th) * math.sin(ph), math.cos(th))
            per = {e[0]: 0.0 for e in crossing}
            s = 0.0
            for seg in mm.materialsBetween(V(0, 0, 0), V(*(s_end * c for c in d))):
                mat, t = seg.first, seg.second
                mid = s + t / 2
                s += t
                if mat.GetName() in EMPTY:
                    continue
                x = t / mat.radLength()
                r, z = mid * math.sin(th), abs(mid * math.cos(th))
                ray_total += x
                e = find(r, z, ELEMENTS)
                if e is None:
                    ray_unassigned += x
                    continue
                normal = x * (math.sin(th) if e[1] == B else abs(math.cos(th)))
                if e[0] in per:
                    per[e[0]] += normal
                    materials[e[0]][mat.GetName()] = materials[e[0]].get(mat.GetName(), 0.0) + normal
                else:  # material in a box the ray's nominal crossing misses (box edge)
                    ray_unassigned += x
            for name, v in per.items():
                sums[name] += v
                counts[name] += 1
        rays.append({"theta_deg": th_deg, "x_over_x0": ray_total / N_PHI,
                     "unassigned_x_over_x0": ray_unassigned / N_PHI})
    result = {
        "geometry": os.environ["MUCOLL_GEO"],
        "rays": {"theta_step_deg": THETA_STEP_DEG, "n_phi": N_PHI, "per_theta": rays},
        "elements": [],
    }
    for name, kind, pos, rr, zz, meas, src in ELEMENTS:
        n = counts[name]
        mean = sums[name] / n if n else 0.0
        mats = {k: v / n for k, v in sorted(materials[name].items(), key=lambda kv: -kv[1])} if n else {}
        result["elements"].append({
            "name": name, "kind": kind, "position_cm": pos, "r_cm": rr, "abs_z_cm": zz,
            "measurement": meas, "source": src, "rays": n, "x_over_x0": mean, "materials": mats,
        })
        print(f"{name:11s} {kind:6s} pos {pos:8.3f}  x/X0 {100 * mean:7.4f} %  rays {n:6d}  "
              + ", ".join(f"{k} {100 * v:.3f}" for k, v in list(mats.items())[:3]))
    out.write_text(json.dumps(result, indent=1))
    n_rays = n_theta * N_PHI
    print(f"{n_rays} rays in {time.monotonic() - t_start:.1f} s", file=sys.stderr)
    print("wrote", out)


if __name__ == "__main__":
    main()
