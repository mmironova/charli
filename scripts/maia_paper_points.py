#!/usr/bin/env python3
"""Read the plotted values out of the MAIA paper's no-BIB track resolution figures.

The figures are vector SVGs (matplotlib) from the arXiv HTML of arXiv:2502.00181v1,
Figure 14a (sigma(pT)/pT vs theta) and Figure 15a (sigma(d0) vs theta), single muons,
no BIB. They are not in v2, which shows the resolutions with BIB only. Local copies:
refs/maia_2502.00181_figures/v1_res_{pt,d0}_v_theta_nobib.svg.

Each marker is a circle path whose transform holds its centre; the axes frame is the
clip rectangle of the plot. Both axes are read from the rendered figure: x is theta in
degrees, linear 0-180; y is logarithmic, 1e-3 to 1e-1 mm (d0) or 1e-3 to 1 (pT).
The markers must land on the bin centres 30, 60, ..., 150 degrees (checked).

    python3 scripts/maia_paper_points.py [OUT_JSON]
"""

from __future__ import annotations

import json
import math
import re
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
FIGS = REPO.parent / "refs" / "maia_2502.00181_figures"
OUT = REPO.parent / "refs" / "maia_2502.00181_figures" / "maia_v1_nobib_resolutions.json"

# Marker colour -> pT range of the sample (legend of both figures).
COLOURS = {
    "#0072b2": "0-50",
    "#009e73": "50-250",
    "#d55e00": "250-1000",
    "#cc79a7": "1000-5000",
}
FIGURES = {
    "d0_mm": ("v1_res_d0_v_theta_nobib.svg", (-3.0, -1.0)),
    "pt_rel": ("v1_res_pt_v_theta_nobib.svg", (-3.0, 0.0)),
}
THETA_CENTRES = (30, 60, 90, 120, 150)
THETA_HALF_WIDTH = 15


def read(svg: Path, log_range: tuple[float, float]) -> dict[str, list[dict]]:
    text = svg.read_text()
    height = float(re.search(r'viewBox="0 0 [\d.]+ ([\d.]+)"', text).group(1))
    # Axes frame: the plot clip rectangle "M x0 y0 H x1 V y1" in flipped (y-up) coordinates.
    x0, y0, x1, y1 = map(float, re.search(
        r'd="M([\d.]+) ([\d.]+)H([\d.]+)V([\d.]+)H[\d.]+Z"', text).groups())
    top, bottom = height - y1, height - y0  # in SVG (y-down) coordinates
    lo, hi = log_range
    points: dict[str, list[dict]] = {name: [] for name in COLOURS.values()}
    for tx, ty, colour in re.findall(
            r'<path transform="matrix\(1,0,0,-1,([\d.]+),([\d.]+)\)" d="M0-3C[^"]*" fill="(#[0-9a-f]{6})"', text):
        if colour not in COLOURS:
            continue
        theta = (float(tx) - x0) / (x1 - x0) * 180.0
        centre = min(THETA_CENTRES, key=lambda c: abs(c - theta))
        if abs(theta - centre) > 0.5:  # the legend marker, not a data point
            continue
        value = 10 ** (lo + (hi - lo) * (bottom - float(ty)) / (bottom - top))
        points[COLOURS[colour]].append({
            "theta_deg": round(theta, 2),
            "theta_bin_deg": [centre - THETA_HALF_WIDTH, centre + THETA_HALF_WIDTH],
            "value": value,
        })
    for name, rows in points.items():
        rows.sort(key=lambda r: r["theta_deg"])
        if [round(r["theta_deg"]) for r in rows] != list(THETA_CENTRES):
            raise ValueError(f"{svg.name}, pT {name}: markers at {[r['theta_deg'] for r in rows]}")
    return points


def main() -> None:
    out = Path(sys.argv[1]) if len(sys.argv) > 1 else OUT
    result = {
        "source": "arXiv:2502.00181v1 (MAIA), Fig. 14a (sigma(pT)/pT) and Fig. 15a (sigma(d0)); "
                  "single muons from the origin, no BIB, lattice v04, sqrt(s) = 10 TeV; "
                  "Gaussian-fit widths of reco - truth, tracks passing the paper's cleaning cuts",
        "pt_ranges_gev": list(COLOURS.values()),
    }
    for key, (name, log_range) in FIGURES.items():
        result[key] = read(FIGS / name, log_range)
    out.write_text(json.dumps(result, indent=1))
    for key in FIGURES:
        print(key)
        for pt, rows in result[key].items():
            scale = 1e3 if key == "d0_mm" else 1.0
            print(f"  pT {pt:>9}: " + "  ".join(f"{r['value'] * scale:.4g}" for r in rows)
                  + ("  (um)" if key == "d0_mm" else ""))
    print("wrote", out)


if __name__ == "__main__":
    main()
