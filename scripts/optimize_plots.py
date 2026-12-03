#!/usr/bin/env python3
"""Plots of the optimisation report ($DETOPT_RUNS/_optimize/report.json, from
`./run.sh python -m detopt.optimize report`).

    source /cvmfs/sft.cern.ch/lcg/views/LCG_106/x86_64-el9-gcc13-opt/setup.sh
    python3 scripts/optimize_plots.py [REPORT_JSON] [OUT_DIR]

- best_sigma_vs_evaluations: lowest sigma_mu_hcc found so far, BO and grid, with the
  baseline's seed spread as a band.
- hypervolume_vs_evaluations: hypervolume of (sigma_mu_hcc, d_r, d_m, d_res) dominated by
  the points found so far (reference point in the report), BO and grid.
- pareto_front: sigma_mu_hcc against the total technology distance d_r + d_m + d_res, all
  evaluated designs; Pareto-optimal ones (4 objectives) coloured by the parameter that
  carries most of their distance.
- precision_per_distance: improvement of sigma_mu_hcc from d = 0 to 1 for each parameter,
  in % of the baseline: GP and straight-line fits to all designs.
"""

import json
import os
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path.home() / ".claude/skills/physics-plots/scripts"))
import plotstyle as ps  # noqa: E402
import ROOT  # noqa: E402

PARAMS = ("inner_radius_mm", "material_x0_percent", "hit_resolution_um")
LABEL = {"inner_radius_mm": "radius", "material_x0_percent": "material", "hit_resolution_um": "resolution"}
COL = {"bo": ps.hexcolor("#bd1f01"), "grid": ps.hexcolor("#3f90da")}
NAME = {"bo": "Bayesian optimisation", "grid": "3#times3#times3 grid"}
PCOL = {"inner_radius_mm": ps.hexcolor("#e76300"), "material_x0_percent": ps.hexcolor("#832db6"),
        "hit_resolution_um": ps.hexcolor("#3f90da")}


def header(rep, extra=None):
    ps.text(0.20, 0.87, "FCC-ee", size=0.05, font=62)
    ps.text(0.345, 0.87, "Simulation", size=0.05)
    ps.text(0.20, 0.81, ps.fix(f"IDEA, Delphes, #sqrt{{s}} = 240 GeV, {rep['n_events_per_sample'] // 1000}k events per sample"), size=0.04)
    if extra:
        ps.text(0.20, 0.75, ps.fix(extra), size=0.04)


def staircase(y):
    """x, y of a best-so-far curve drawn as steps (it only changes at an evaluation)."""
    xs, ys = [], []
    for i, v in enumerate(y, start=1):
        if ys:
            xs.append(i); ys.append(ys[-1])
        xs.append(i); ys.append(v)
    return np.array(xs, float), np.array(ys, float)


def curves(rep, key, ytitle, stem, out, ymin=None):
    n = max(len(rep["campaigns"][c][key]) for c in rep["campaigns"])
    vals = np.concatenate([np.asarray(rep["campaigns"][c][key], float) for c in rep["campaigns"]])
    vals = vals[np.isfinite(vals)]
    lo, hi = (vals.min(), vals.max()) if len(vals) else (0, 1)
    band = key == "best_sigma" and "baseline_seed_mean" in rep
    if band:
        m, s = rep["baseline_seed_mean"], rep["noise_sigma"]
        lo, hi = min(lo, m - s), max(hi, m + s, rep["baseline_sigma"])
    pad = 0.08 * (hi - lo or abs(hi) or 1)
    y0 = ymin if ymin is not None else lo - pad
    c = ps.canvas(f"c_{stem}")
    # data in the lower 62 % of the frame, label and legend above
    ps.frame(0.5, n + 0.5, y0, y0 + (hi + pad - y0) / 0.62, "Number of evaluations", ytitle)
    leg = ps.legend(0.50, 0.56, 0.93, 0.73, size=0.035)
    if band:
        b = ps.band([0.5, n + 0.5], [m - s] * 2, [m + s] * 2, ps.hexcolor("#d9d9d9"))
        ps.hline(m, 0.5, n + 0.5, style=2, color=ROOT.kGray + 2)
        leg.AddEntry(b, f"baseline, {rep['noise_seeds']} seeds: mean #pm 1#sigma", "f")
    for camp, cr in rep["campaigns"].items():
        y = np.asarray(cr[key], float)
        ok = np.isfinite(y)
        if not ok.any():
            continue
        xs, ys = staircase(y[ok])
        g = ps.line(xs, ys, COL[camp], width=2)
        leg.AddEntry(g, NAME[camp], "l")
    header(rep, "Z(#nu#nu)H + Z(ll)H, H #rightarrow c#bar{c}")
    leg.Draw()
    ps.save(c, f"{out}/{stem}")


def pareto(rep, out):
    pts = rep["all_points"]
    tot = np.array([sum(p["d"]) for p in pts])
    sig = np.array([p["sigma"] for p in pts])
    par = np.array([p["pareto"] for p in pts])
    c = ps.canvas("c_pareto")
    span = sig.max() - sig.min() or 0.1
    y0 = sig.min() - 0.08 * span
    ps.frame(-0.1, 3.1, y0, y0 + 1.08 * span / 0.55, "Total technology distance d_{r} + d_{m} + d_{res}",
             "Expected #sigma(#mu_{c#bar{c}}) [%]")
    leg = ps.legend(0.53, 0.53, 0.93, 0.74, size=0.028)
    # lowest sigma reached at each total distance (the front in this 2D projection)
    order = np.argsort(tot)
    env_x, env_y, best = [], [], np.inf
    for i in order:
        if sig[i] < best:
            if env_x:
                env_x.append(tot[i]); env_y.append(best)
            best = sig[i]
            env_x.append(tot[i]); env_y.append(best)
    env_x.append(3.0); env_y.append(best)
    env = ps.line(env_x, env_y, ROOT.kBlack, style=2, width=1)
    leg.AddEntry(env, "lowest #sigma up to a total distance", "l")
    g = ps.line(tot[~par], sig[~par], ROOT.kGray + 1, width=0, marker=24, msize=0.9)
    leg.AddEntry(g, "dominated (4 objectives)", "p")
    dom = np.array([int(np.argmax(p["d"])) if sum(p["d"]) > 0 else -1 for p in pts])
    for i, p in enumerate(PARAMS):
        m = par & (dom == i)
        if m.any():
            gp = ps.line(tot[m], sig[m], PCOL[p], width=0, marker=20, msize=1.1)
            leg.AddEntry(gp, f"Pareto-optimal, mainly {LABEL[p]}", "p")
    b = ps.line([0.0], [rep["baseline_sigma"]], ROOT.kBlack, width=0, marker=29, msize=2.0)
    leg.AddEntry(b, "baseline", "p")
    # the noise on one design: a single error bar beside the points
    e = ROOT.TGraphErrors(1, np.array([2.75]), np.array([np.median(sig)]), np.zeros(1), np.array([rep["noise_sigma"]]))
    e.SetMarkerSize(0); e.SetLineWidth(2); e.SetLineColor(ROOT.kGray + 2)
    e.Draw("E SAME"); ps.keep(e)
    leg.AddEntry(e, "#pm1#sigma noise of one design", "e")
    header(rep, "Pareto front of #sigma(#mu_{c#bar{c}}), d_{r}, d_{m}, d_{res}")
    leg.Draw()
    ps.save(c, f"{out}/pareto_front")


def precision(rep, out):
    s0 = rep["baseline_sigma"]
    g, lin = rep["precision_per_distance"], rep.get("precision_per_distance_linear")
    series = [(g, "gain_full_range", 21, "#3f90da", "Gaussian-process fit")]
    if lin:
        series.append((lin, "gain_full_range", 20, "#000000", "straight-line fit"))
    c = ps.canvas("c_prec")
    vals = [100 * src[p][k] / s0 for src, k, *_ in series for p in PARAMS]
    errs = [100 * src[p][k + "_err"] / s0 for src, k, *_ in series for p in PARAMS]
    top = max(v + e for v, e in zip(vals, errs))
    bot = min(0, min(v - e for v, e in zip(vals, errs)))
    y0 = bot - 0.05 * (top - bot)
    fr = ps.frame(0.5, 3.5, y0, y0 + (top - y0) / 0.6, "",
                  "Gain from d = 0 to 1 [% of #sigma_{baseline}]")
    fr.GetXaxis().SetLabelSize(0)
    fr.GetXaxis().SetNdivisions(0)
    for i, p in enumerate(PARAMS):  # category names under the axis
        x = 0.16 + (1 - 0.16 - 0.05) * (i + 0.5) / 3
        ps.text(x, 0.10, LABEL[p], size=0.045, align=21)
    leg = ps.legend(0.20, 0.60, 0.60, 0.71, size=0.035)
    n = len(series)
    for j, (src, k, marker, colour, name) in enumerate(series):
        x = np.array([i + 1 + (j - (n - 1) / 2) * 0.25 for i in range(3)], float)
        y = np.array([100 * src[p][k] / s0 for p in PARAMS])
        e = np.array([100 * src[p][k + "_err"] / s0 for p in PARAMS])
        gr = ROOT.TGraphErrors(3, x, y, np.zeros(3), e)
        gr.SetMarkerStyle(marker); gr.SetMarkerSize(1.3); gr.SetLineWidth(2)
        col = ps.hexcolor(colour)
        gr.SetMarkerColor(col); gr.SetLineColor(col)
        gr.Draw("P SAME")
        ps.keep(gr)
        leg.AddEntry(gr, name, "pe")
    ps.hline(0, 0.5, 3.5, style=2)
    header(rep, f"Fits to all {len(rep['all_points'])} evaluated designs")
    leg.Draw()
    ps.save(c, f"{out}/precision_per_distance")


def main():
    runs = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))
    report = Path(sys.argv[1]) if len(sys.argv) > 1 else runs / "_optimize" / "report.json"
    out = Path(sys.argv[2]) if len(sys.argv) > 2 else report.parent / "plots"
    out.mkdir(parents=True, exist_ok=True)
    rep = json.loads(report.read_text())
    curves(rep, "best_sigma", "Best #sigma(#mu_{c#bar{c}}) so far [%]", "best_sigma_vs_evaluations", out)
    curves(rep, "hypervolume", "Dominated hypervolume", "hypervolume_vs_evaluations", out, ymin=0)
    pareto(rep, out)
    precision(rep, out)


if __name__ == "__main__":
    main()
