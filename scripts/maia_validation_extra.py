#!/usr/bin/env python3
"""Inputs for the extra MAIA fast-chain validation plots (scripts/plot_maia_validation_extra.py).

    ./run.sh python scripts/maia_validation_extra.py

Writes $DETOPT_RUNS/_maia_validation/extra.json with
  material    x/X0 along straight lines from the IP vs theta: the TrackCovariance table as
              Delphes reads it from the rendered baseline card, and the full k4geo MAIA_v0
              geometry (cards/maia_v0_material.json, fullsim/maia_material.py), both up to
              the end of the tracker (r 149.97 cm, |z| 230.6 cm)
  curves      sigma(d0) and sigma(pT)/pT vs pT at fixed theta, from Delphes' per-track
              covariance (ObsTrk, as TrackCovariance computes it), mu-
  residuals   reco - truth of Delphes' smearing for three (pT range, theta bin) cells, as in
              scripts/maia_validation.py (same gun), with the +-2 sigma Gaussian fit

Cost: seconds of one core (no event loop; about 15k ObsTrk tracks).
"""

from __future__ import annotations

import json
import math
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent))
import maia_validation as V  # noqa: E402

MATERIAL = V.REPO / "cards" / "maia_v0_material.json"
R_END, Z_END = 1.4997, 2.306  # m, as fullsim/maia_material.py
CURVE_THETA = (90, 60, 30, 20)  # 90, 60, 30: centres of the paper bins 75-105, 45-75, 15-45
CURVE_PT = np.geomspace(1.0, 5000.0, 41)
CELLS = [("1000-5000", (15, 45), "pt"), ("1000-5000", (75, 105), "pt"), ("0-50", (75, 105), "d0")]
N_PER_CELL = 6000


def table(text: str) -> list[tuple]:
    """(type, label, xmin, xmax, pos, w, X0) of every layer line, as SolGeom::Read parses them."""
    rows = []
    for line in text.splitlines():
        cols = line.split()
        try:
            rows.append((int(cols[0]), cols[1], *map(float, cols[2:7])))
        except (ValueError, IndexError):
            continue
    return rows


def straight_material(rows, theta: float) -> float:
    """x/X0 of the table along a straight line from the IP at polar angle theta."""
    st, ct = math.sin(theta), math.cos(theta)
    s_end = min(R_END / st, Z_END / abs(ct) if abs(ct) > 1e-9 else math.inf)
    total = 0.0
    for typ, _, lo, hi, pos, w, x0 in rows:
        if w <= 0:
            continue
        if typ == 1:  # cylinder at r = pos, lo <= z <= hi
            s = pos / st
            if s <= s_end and lo <= s * ct <= hi:
                total += w / x0 / st
        else:  # disk at z = pos, lo <= r <= hi
            if pos * ct <= 0:
                continue
            s = pos / ct
            if s <= s_end and lo <= s * st <= hi:
                total += w / x0 / abs(ct)
    return total


def main() -> None:
    ROOT = V.load_delphes()
    ROOT.gRandom.SetSeed(V.SEED + 7)
    card = V.rendered_card()
    geo, bz, text = V.geometry_from_card(ROOT, card)
    rows = table(str(text))

    full = json.loads(MATERIAL.read_text())["rays"]["per_theta"]
    material = [{"theta_deg": r["theta_deg"], "full_geometry": r["x_over_x0"],
                 "full_geometry_unassigned": r["unassigned_x_over_x0"],
                 "fast_chain": straight_material(rows, math.radians(r["theta_deg"]))} for r in full]

    curves = {}
    for th in CURVE_THETA:
        pts = []
        for pt in CURVE_PT:
            c = V.obs_track(ROOT, geo, float(pt), math.radians(th), 0.3).GetCov()
            pts.append({"pt": float(pt), "sigma_d0_um": math.sqrt(c(0, 0)) * 1e6,
                        "sigma_pt_rel": 2 * math.sqrt(c(2, 2)) * pt / (0.2998 * bz)})
        curves[str(th)] = pts

    rng = np.random.default_rng(V.SEED + 11)
    residuals = []
    for name, (t0, t1), kind in CELLS:
        lo, hi = V.PT_RANGES[name]
        x = []
        while len(x) < N_PER_CELL:
            pt, th = rng.uniform(lo, hi), math.radians(rng.uniform(t0, t1))
            trk = V.obs_track(ROOT, geo, pt, th, rng.uniform(0, 2 * math.pi))
            if trk.GetUmeas() < 6:
                continue
            x.append(trk.GetObsP().Pt() / pt - 1 if kind == "pt" else trk.GetObsPar()[0] * 1e6)
        x = np.array(x)
        sigma, err = V.gauss_sigma(ROOT, x, 2.0)
        paper = json.loads(V.PAPER.read_text())
        pkey = "pt_rel" if kind == "pt" else "d0_mm"
        prow = [r for r in paper[pkey][name] if r["theta_bin_deg"] == [t0, t1]][0]
        residuals.append({"range": name, "theta_bin_deg": [t0, t1], "kind": kind, "n": len(x),
                          "values": x.tolist(), "fit_sigma": sigma, "fit_sigma_err": err,
                          "fit_mean": float(np.median(x)),
                          "paper_sigma": prow["value"] * (1e3 if kind == "d0" else 1.0)})
        print(f"{name} {t0}-{t1} {kind}: fit sigma {sigma:.4g}, paper {residuals[-1]['paper_sigma']:.4g}")

    out = V.OUT / "extra.json"
    out.write_text(json.dumps({"card": str(card), "bz": bz, "material": material, "curves": curves,
                               "residuals": residuals}))
    print("wrote", out)


if __name__ == "__main__":
    main()
