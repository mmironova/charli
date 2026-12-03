#!/usr/bin/env python3
"""Plots of fullsim/fit.py's d0 resolutions ($DETOPT_RUNS/_fullsim/d0_resolution.json).

    source /cvmfs/sft.cern.ch/lcg/views/LCG_106/x86_64-el9-gcc13-opt/setup.sh
    python3 fullsim/plot_d0.py [JSON] [OUT_DIR]

- d0_resolution, d0_ratio: vertex + silicon-wrapper measurements, drift chamber as material
  only, in both simulations (all momenta). sigma(d0) for each design, full simulation
  (markers) and Delphes (dashed lines); and each design's sigma(d0) over the baseline's.
- d0_resolution_fulltracker, d0_ratio_fulltracker: with the drift-chamber measurements too
  (as in the analysis), from 2 GeV (fullsim/fit.py's drift-chamber hit selection fails at 1 GeV).
"""

import json
import os
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path.home() / ".claude/skills/physics-plots/scripts"))
import plotstyle as ps  # noqa: E402
import ROOT  # noqa: E402

COL = {"baseline": "#000000", "best": "#3f90da", "bad": "#bd1f01"}
NAME = {"baseline": "baseline", "best": "best point", "bad": "bad point"}
MARK = {"baseline": 20, "best": 21, "bad": 22}
P_LABELS = (1, 2, 5, 10, 20, 50)


def design_text(d):
    return ps.fix(f"{d['inner_radius_mm']:g} mm, {d['material_x0_percent']:.2g}% X_{{0}}, {d['hit_resolution_um']:g} #mum")


TRACKER = {"_vtxwrap": "Vertex detector + silicon wrapper", "": "Vertex detector + drift chamber + wrapper"}


def header(extra, tracker):
    ps.text(0.20, 0.87, "FCC-ee", size=0.05, font=62)
    ps.text(0.345, 0.87, "Simulation", size=0.05)
    ps.text(0.20, 0.81, ps.fix(f"IDEA, single #mu^{{-}}, 80#circ < #theta < 100#circ; {extra}"), size=0.036)
    ps.text(0.20, 0.755, ps.fix(TRACKER[tracker]), size=0.036)


def arrays(rows, key="sigma_d0_um", pmin=0.0):
    rows = [r for r in rows if r["p_gev"] >= pmin]
    p = np.array([r["p_gev"] for r in rows], float)
    return p, np.array([r[key] for r in rows], float), np.array([r.get(key + "_err", 0.0) for r in rows], float)


def errgraph(x, y, e, colour, marker):
    g = ROOT.TGraphErrors(len(x), x.astype(float), y.astype(float), np.zeros(len(x)), e.astype(float))
    g.SetMarkerStyle(marker); g.SetMarkerSize(1.2); g.SetLineWidth(2)
    c = ps.hexcolor(colour)
    g.SetMarkerColor(c); g.SetLineColor(c)
    g.Draw("P SAME")
    ps.keep(g)
    return g


def resolution(res, out, tracker, pmin, stem):
    c = ps.canvas("c_d0" + stem, logx=True, logy=True)
    ys = [r["sigma_d0_um"] for d in res.values() for k in ("fullsim", "delphes") for r in d[k + tracker]
          if r["p_gev"] >= pmin]
    xmin = 0.8 if pmin < 1 else 0.8 * pmin
    ymin, ymax = 0.8 * min(ys), ps.log_headroom(0.8 * min(ys), max(ys), 0.32)
    fr = ps.frame(xmin, 65, ymin, ymax, "Muon momentum [GeV]", "#sigma(d_{0}) [#mum]")
    ps.log_x_labels(fr, [v for v in P_LABELS if v >= xmin], ymin)
    # the curves fall from top left to bottom right: the legend sits in the empty bottom left
    leg = ps.legend(0.19, 0.18, 0.48, 0.40, size=0.032)
    for name, d in res.items():
        p, y, e = arrays(d["fullsim" + tracker], pmin=pmin)
        g = errgraph(p, y, e, COL[name], MARK[name])
        pd, yd, _ = arrays(d["delphes" + tracker], pmin=pmin)
        ps.line(pd, yd, ps.hexcolor(COL[name]), style=2, width=2)
        leg.AddEntry(g, NAME[name], "p")
    dash = ps.line([1e3, 2e3], [1, 1], ROOT.kBlack, style=2, width=2)
    gfs = ROOT.TGraph(); gfs.SetMarkerStyle(24); ps.keep(gfs)
    leg.AddEntry(gfs, "Geant4 full simulation", "p")
    leg.AddEntry(dash, "Delphes", "l")
    header("layer 1 varied", tracker)
    leg.Draw()
    ps.save(c, f"{out}/{stem}")


def ratio(res, out, tracker, pmin, stem):
    base = res["baseline"]
    c = ps.canvas("c_ratio" + stem, logx=True)
    vals = []
    curves = []
    for name in ("best", "bad"):
        for sim in ("fullsim", "delphes"):
            p, y, e = arrays(res[name][sim + tracker], pmin=pmin)
            _, y0, e0 = arrays(base[sim + tracker], pmin=pmin)
            r = y / y0
            er = r * np.hypot(e / y, e0 / y0)
            curves.append((name, sim, p, r, er))
            vals += list(r + er) + list(r - er)
    lo, hi = min(vals), max(vals)
    span = hi - lo
    xmin = 0.8 if pmin < 1 else 0.8 * pmin
    fr = ps.frame(xmin, 65, lo - 0.08 * span, hi + 0.7 * span, "Muon momentum [GeV]",
                  "#sigma(d_{0}) / #sigma(d_{0}) of the baseline")
    ps.log_x_labels(fr, [v for v in P_LABELS if v >= xmin], lo - 0.08 * span)
    ps.hline(1.0, xmin, 65, style=3)
    leg = ps.legend(0.50, 0.55, 0.93, 0.74, size=0.033)
    for name, sim, p, r, er in curves:
        if sim == "fullsim":
            g = errgraph(p, r, er, COL[name], MARK[name])
            leg.AddEntry(g, f"{NAME[name]}, Geant4", "pe")
        else:
            gl = ps.line(p, r, ps.hexcolor(COL[name]), style=2, width=2)
            leg.AddEntry(gl, f"{NAME[name]}, Delphes", "l")
    header(f"baseline {design_text(base['design'])}", tracker)
    leg.Draw()
    ps.save(c, f"{out}/{stem}")


def main():
    runs = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))
    src = Path(sys.argv[1]) if len(sys.argv) > 1 else runs / "_fullsim" / "d0_resolution.json"
    out = Path(sys.argv[2]) if len(sys.argv) > 2 else src.parent / "plots"
    out.mkdir(parents=True, exist_ok=True)
    res = json.loads(src.read_text())
    resolution(res, out, "_vtxwrap", 0.0, "d0_resolution")
    ratio(res, out, "_vtxwrap", 0.0, "d0_ratio")
    resolution(res, out, "", 2.0, "d0_resolution_fulltracker")
    ratio(res, out, "", 2.0, "d0_ratio_fulltracker")


if __name__ == "__main__":
    main()
