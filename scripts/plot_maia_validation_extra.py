#!/usr/bin/env python3
"""Extra validation plots of the MAIA fast chain, from scripts/maia_validation_extra.py.

    source /cvmfs/sft.cern.ch/lcg/views/LCG_106/x86_64-el9-gcc13-opt/setup.sh
    python3 scripts/plot_maia_validation_extra.py [EXTRA_JSON] [OUT_DIR]

maia_material      x/X0 to the end of the tracker along straight lines from the IP vs theta:
                   full k4geo MAIA_v0 geometry vs the TrackCovariance table of the card;
                   lower panel: table / full geometry
maia_curve_d0,     sigma(d0) and sigma(pT)/pT vs pT at fixed theta (Delphes per-track
maia_curve_pt      covariance), with the paper's no-BIB points (arXiv:2502.00181v1) for the
                   matching theta bin drawn across their pT range
maia_resid_*       reco - truth for single cells with the +-2 sigma Gaussian fit (solid) and a
                   Gaussian with the paper's width (dashed), lin and log; the first and last
                   bins hold the under- and overflow
"""

import json
import math
import os
import sys
from pathlib import Path

sys.path.insert(0, str(Path.home() / ".claude/skills/physics-plots/scripts"))
import plotstyle as ps  # noqa: E402
import ROOT  # noqa: E402

DEFAULT = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs")) \
    / "_maia_validation" / "extra.json"
PAPER = Path(__file__).resolve().parents[2] / "refs" / "maia_2502.00181_figures" / "maia_v1_nobib_resolutions.json"
THETA_COLOUR = {"90": 1, "60": 2, "30": 3, "20": 5}
PAPER_BIN = {"90": [75, 105], "60": [45, 75], "30": [15, 45]}
PT_RANGE = {"0-50": (1.0, 50.0), "50-250": (50.0, 250.0), "250-1000": (250.0, 1000.0),
            "1000-5000": (1000.0, 5000.0)}
RANGE_LABEL = {"0-50": "p_{T} = 1-50 GeV", "1000-5000": "p_{T} = 1-5 TeV"}


def header(y=0.87, size=0.045, lines=()):
    ps.text(0.20, y, "Muon Collider", size=size * 1.15, font=62)
    ps.text(0.20 + 0.245 * size / 0.045, y, "Simulation", size=size * 1.15)
    for i, ln in enumerate(lines):
        ps.text(0.20, y - (i + 1) * 1.35 * size, ln, size=size)


def two_pads(name):
    c = ROOT.TCanvas(name, "", 800, 800)
    ps.keep(c)
    top = ROOT.TPad(f"t_{name}", "", 0, 0.32, 1, 1)
    bot = ROOT.TPad(f"b_{name}", "", 0, 0, 1, 0.32)
    ps.keep(top, bot)
    top.SetLeftMargin(0.15); top.SetRightMargin(0.04); top.SetTopMargin(0.05); top.SetBottomMargin(0.015)
    bot.SetLeftMargin(0.15); bot.SetRightMargin(0.04); bot.SetTopMargin(0.03); bot.SetBottomMargin(0.36)
    top.Draw(); bot.Draw()
    return c, top, bot


# --------------------------------------------------------------------------- material
def plot_material(d, out):
    rows = [r for r in d["material"] if r["theta_deg"] <= 90]
    th = [r["theta_deg"] for r in rows]
    full = [100 * r["full_geometry"] for r in rows]
    fast = [100 * r["fast_chain"] for r in rows]
    c, top, bot = two_pads("material")
    top.cd()
    fr = top.DrawFrame(10, 0, 90, 1.55 * max(full))
    ps.keep(fr)
    fr.GetYaxis().SetTitle(ps.fix("x / X_{0} [%]"))
    fr.GetYaxis().SetTitleSize(0.058); fr.GetYaxis().SetLabelSize(0.052); fr.GetYaxis().SetTitleOffset(1.1)
    fr.GetXaxis().SetLabelSize(0); fr.GetXaxis().SetTitleSize(0)
    gf = ps.line(th, full, ROOT.kBlack, width=2)
    gd = ps.line(th, fast, ps.palette(1), style=2, width=2)
    header(lines=("MAIA tracker, straight lines from the IP",
                  "to r = 1.50 m or |z| = 2.31 m"))
    leg = ps.legend(0.42, 0.60, 0.93, 0.73, size=0.040)
    leg.AddEntry(gf, "k4geo MAIA_v0 (DD4hep)", "l")
    leg.AddEntry(gd, "Delphes TrackCovariance table", "l")
    leg.Draw()
    top.RedrawAxis()
    bot.cd()
    fb = bot.DrawFrame(10, 0.82, 90, 1.18)
    ps.keep(fb)
    fb.GetXaxis().SetTitle(ps.fix("#theta [#circ]"))
    fb.GetYaxis().SetTitle(ps.fix("Delphes / full"))
    for ax in (fb.GetXaxis(), fb.GetYaxis()):
        ax.SetTitleSize(0.13); ax.SetLabelSize(0.115)
    fb.GetYaxis().SetTitleOffset(0.52); fb.GetYaxis().SetNdivisions(504); fb.GetXaxis().SetTitleOffset(1.15)
    ps.hline(1.0, 10, 90, style=2)
    ps.line(th, [a / b for a, b in zip(fast, full)], ps.palette(1), width=2)
    bot.RedrawAxis()
    ps.save(c, str(out / "maia_material"))


# --------------------------------------------------------------------------- curves
def plot_curves(d, paper, kind, out):
    key, pkey = ("sigma_d0_um", "d0_mm") if kind == "d0" else ("sigma_pt_rel", "pt_rel")
    scale = 1e3 if kind == "d0" else 1.0
    ytitle = "#sigma(d_{0}) [#mum]" if kind == "d0" else "#sigma(p_{T}) / p_{T}"
    vals = [p[key] for curve in d["curves"].values() for p in curve]
    vals += [r["value"] * scale for rng in paper[pkey].values() for r in rng]
    ymin = 0.7 * min(vals)
    ymax = ps.log_headroom(ymin, max(vals), frac=0.45)
    c = ps.canvas(f"curve_{kind}", logx=True, logy=True, bottom=0.15)
    fr = ps.frame(1, 5000, ymin, ymax, "p_{T} [GeV]", ytitle)
    fr.GetXaxis().SetTitleOffset(1.25)
    if kind == "d0":
        fr.GetYaxis().SetMoreLogLabels(); fr.GetYaxis().SetNoExponent()
    leg = ps.legend(0.58, 0.59, 0.93, 0.79, size=0.036, header="Delphes, fixed #theta")
    leg2 = ps.legend(0.20, 0.59, 0.55, 0.75, size=0.036, header="MAIA paper, #theta bin")
    for name, curve in d["curves"].items():
        col = ps.palette(THETA_COLOUR[name])
        g = ps.line([p["pt"] for p in curve], [p[key] for p in curve], col, width=2)
        leg.AddEntry(g, f"#theta = {name}#circ", "l")
        if name in PAPER_BIN:
            lo_b, hi_b = PAPER_BIN[name]
            gp = ROOT.TGraphAsymmErrors(len(PT_RANGE))
            ps.keep(gp)
            for j, (rng, (lo, hi)) in enumerate(PT_RANGE.items()):
                v = [r["value"] for r in paper[pkey][rng] if r["theta_bin_deg"] == [lo_b, hi_b]][0] * scale
                x = math.sqrt(lo * hi)
                gp.SetPoint(j, x, v)
                gp.SetPointError(j, x - lo, hi - x, 0, 0)
            gp.SetMarkerStyle(20); gp.SetMarkerSize(1.1); gp.SetMarkerColor(col); gp.SetLineColor(col)
            gp.SetLineWidth(2)
            gp.Draw("P Z same")
            leg2.AddEntry(gp, f"{lo_b}-{hi_b}#circ", "lp")
    header(lines=("MAIA, single #mu^{-} from the origin, no BIB",))
    leg.Draw(); leg2.Draw()
    ps.log_x_labels(fr, (1, 3, 10, 30, 100, 300, 1000, 3000), ymin)
    ROOT.gPad.RedrawAxis()
    ps.save(c, str(out / f"maia_curve_{kind}"))


# --------------------------------------------------------------------------- residuals
def plot_residual(cell, out):
    kind, sig, psig = cell["kind"], cell["fit_sigma"], cell["paper_sigma"]
    mean = cell["fit_mean"]
    half = 5 * max(sig, psig)
    xtitle = "p_{T}^{reco} / p_{T}^{true} - 1" if kind == "pt" else "d_{0}^{reco} - d_{0}^{true} [#mum]"
    t0, t1 = cell["theta_bin_deg"]
    stem = f"maia_resid_{kind}_{cell['range']}_theta{t0}-{t1}"
    c = ps.canvas(stem, bottom=0.15)
    h = ps.th1(stem, (80, mean - half, mean + half), cell["values"], ROOT.kBlack, xtitle=xtitle,
               ytitle="Tracks / bin")
    h.Draw("HIST")
    h.GetXaxis().SetTitleOffset(1.2)
    width = h.GetBinWidth(1)
    # Normalisation of the fitted Gaussian: refit only its height, mean and width fixed to the fit.
    g = ROOT.TF1(f"g_{stem}", "[0]*exp(-0.5*((x-[1])/[2])**2)", mean - 2 * sig, mean + 2 * sig)
    g.SetParameters(h.GetMaximum(), mean, sig); g.FixParameter(1, mean); g.FixParameter(2, sig)
    h.Fit(g, "QNR0")
    amp = g.GetParameter(0)
    fit = ROOT.TF1(f"f_{stem}", "[0]*exp(-0.5*((x-[1])/[2])**2)", mean - half, mean + half)
    fit.SetParameters(amp, mean, sig); fit.SetLineColor(ps.palette(1)); fit.SetLineWidth(2); fit.SetNpx(400)
    # Same number of tracks under a Gaussian with the paper's width.
    pap = ROOT.TF1(f"p_{stem}", "[0]*exp(-0.5*((x-[1])/[2])**2)", mean - half, mean + half)
    pap.SetParameters(amp * sig / psig, mean, psig); pap.SetLineColor(ps.palette(3)); pap.SetLineStyle(2)
    pap.SetLineWidth(2); pap.SetNpx(400)
    ps.keep(g, fit, pap)
    fit.Draw("same"); pap.Draw("same")
    unit = "" if kind == "pt" else " #mum"
    fmt = (lambda v: f"{v:.4f}") if kind == "pt" else (lambda v: f"{v:.2f}")
    header(lines=("MAIA, single #mu^{-}, no BIB",
                  f"{RANGE_LABEL[cell['range']]}, {t0}-{t1}#circ"), size=0.04)
    leg = ps.legend(0.57, 0.68, 0.93, 0.86, size=0.036)
    leg.SetMargin(0.2)
    leg.AddEntry(h, "Delphes", "l")
    leg.AddEntry(fit, f"fit: #sigma = {fmt(sig)}{unit}", "l")
    leg.AddEntry(pap, f"paper: #sigma = {fmt(psig)}{unit}", "l")
    leg.Draw()
    ps.save_linlog(c, [h], str(out / stem), lin_headroom=1.9, log_headroom=400)


def main() -> None:
    src = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT
    out = Path(sys.argv[2]) if len(sys.argv) > 2 else src.parent / "plots"
    out.mkdir(parents=True, exist_ok=True)
    d = json.loads(src.read_text())
    paper = json.loads(PAPER.read_text())
    plot_material(d, out)
    for kind in ("d0", "pt"):
        plot_curves(d, paper, kind, out)
    for cell in d["residuals"]:
        plot_residual(cell, out)


if __name__ == "__main__":
    main()
