#!/usr/bin/env python3
"""Plots of scripts/maia_validation.py's comparison with the MAIA paper (no BIB).

    source /cvmfs/sft.cern.ch/lcg/views/LCG_106/x86_64-el9-gcc13-opt/setup.sh
    python3 scripts/plot_maia_validation.py [RESOLUTION_JSON] [OUT_DIR]

maia_d0, maia_pt: sigma(d0) and sigma(pT)/pT vs theta for the four pT ranges. Filled
circles: MAIA paper, arXiv:2502.00181v1 Figs. 15a and 14a (full simulation and
reconstruction, single muons, no BIB). Open squares: the detopt MAIA fast chain (Delphes
TrackCovariance, cards/maia_template.tcl at the baseline), Gaussian fit of reco - truth in
+-2 sigma; the vertical bar spans the other width definitions (+-1.5 and +-3 sigma fits,
IQR/1.349). Lower panel: fast chain / paper.
"""

import json
import os
import sys
from pathlib import Path

sys.path.insert(0, str(Path.home() / ".claude/skills/physics-plots/scripts"))
import plotstyle as ps  # noqa: E402
import ROOT  # noqa: E402

DEFAULT = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs")) \
    / "_maia_validation" / "resolution.json"
LABEL = {"0-50": "p_{T} = 1-50 GeV", "50-250": "p_{T} = 50-250 GeV", "250-1000": "p_{T} = 250-1000 GeV",
         "1000-5000": "p_{T} = 1-5 TeV"}
# Small theta offsets so the four ranges do not sit on top of each other.
OFFSET = {"0-50": -4.5, "50-250": -1.5, "250-1000": 1.5, "1000-5000": 4.5}
COLOUR = {"0-50": 1, "50-250": 2, "250-1000": 3, "1000-5000": 5}  # Petroff (1-indexed)

KIND = {
    "d0": dict(key="sigma_d0_um", paper="paper_sigma_d0_um", var="sigma_d0_um_variants", scale=1.0,
               ytitle="#sigma(d_{0}) [#mum]", ymin=1.5, ymax=30.0, ratio="ratio_d0",
               labels=(1, 2, 3, 5, 10, 20)),
    "pt": dict(key="sigma_pt_rel", paper="paper_sigma_pt_rel", var="sigma_pt_rel_variants", scale=1.0,
               ytitle="#sigma(p_{T}) / p_{T}", ymin=1.2e-3, ymax=5.0, ratio="ratio_pt", labels=None),
}


def plot(data: dict, kind: str, out: Path) -> None:
    k = KIND[kind]
    c = ROOT.TCanvas(f"c_{kind}", "", 800, 800)
    ps.keep(c)
    top = ROOT.TPad(f"top_{kind}", "", 0, 0.32, 1, 1)
    bot = ROOT.TPad(f"bot_{kind}", "", 0, 0, 1, 0.32)
    ps.keep(top, bot)
    top.SetLeftMargin(0.15); top.SetRightMargin(0.04); top.SetTopMargin(0.05); top.SetBottomMargin(0.015)
    bot.SetLeftMargin(0.15); bot.SetRightMargin(0.04); bot.SetTopMargin(0.03); bot.SetBottomMargin(0.36)
    top.SetLogy()
    top.Draw(); bot.Draw()

    top.cd()
    fr = top.DrawFrame(0, k["ymin"], 180, k["ymax"])
    ps.keep(fr)
    fr.GetYaxis().SetTitle(ps.fix(k["ytitle"]))
    fr.GetYaxis().SetTitleSize(0.058); fr.GetYaxis().SetLabelSize(0.052); fr.GetYaxis().SetTitleOffset(1.15)
    fr.GetXaxis().SetLabelSize(0); fr.GetXaxis().SetTitleSize(0)
    if kind == "d0":
        fr.GetYaxis().SetMoreLogLabels()
        fr.GetYaxis().SetNoExponent()
    leg = ps.legend(0.18, 0.53, 0.93, 0.725, size=0.042, ncol=2)
    for i, (name, rows) in enumerate(data["ranges"].items()):
        col = ps.palette(COLOUR[name])
        n = len(rows)
        gp = ROOT.TGraphAsymmErrors(n)
        gd = ROOT.TGraphAsymmErrors(n)
        ps.keep(gp, gd)
        for j, r in enumerate(rows):
            lo, hi = r["theta_bin_deg"]
            x = 0.5 * (lo + hi) + OFFSET[name]
            p, d = r[k["paper"]], r[k["key"]]
            alts = list(r[k["var"]].values()) + [d]
            gp.SetPoint(j, x, p)
            gp.SetPointError(j, x - lo, hi - x, 0, 0)
            gd.SetPoint(j, x, d)
            gd.SetPointError(j, 0, 0, d - min(alts), max(alts) - d)
        for g, m in ((gp, 20), (gd, 25)):
            g.SetMarkerStyle(m); g.SetMarkerColor(col); g.SetLineColor(col); g.SetMarkerSize(1.2); g.SetLineWidth(2)
        gp.Draw("P Z same")
        gd.Draw("P Z same")
        leg.AddEntry(gp, ps.fix(LABEL[name]), "l")
    mp = ROOT.TGraph(); md = ROOT.TGraph()
    ps.keep(mp, md)
    mp.SetMarkerStyle(20); md.SetMarkerStyle(25)
    for g in (mp, md):
        g.SetMarkerSize(1.2); g.SetMarkerColor(ROOT.kBlack)
    leg.AddEntry(mp, ps.fix("MAIA paper (full sim.)"), "p")
    leg.AddEntry(md, ps.fix("detopt Delphes"), "p")
    leg.Draw()
    ps.text(0.19, 0.87, "Muon Collider", size=0.052, font=62)
    ps.text(0.445, 0.87, "Simulation", size=0.052)
    ps.text(0.19, 0.81, ps.fix("MAIA, single #mu^{-} from the origin, no BIB"), size=0.042)
    ps.text(0.19, 0.755, ps.fix("Delphes: TrackCovariance, k4geo MAIA_v0, 5 T"), size=0.042)
    top.RedrawAxis()

    bot.cd()
    fb = bot.DrawFrame(0, 0.4, 180, 1.85)
    ps.keep(fb)
    fb.GetXaxis().SetTitle(ps.fix("#theta [#circ]"))
    fb.GetYaxis().SetTitle(ps.fix("Delphes / paper"))
    for ax in (fb.GetXaxis(), fb.GetYaxis()):
        ax.SetTitleSize(0.13); ax.SetLabelSize(0.115)
    fb.GetYaxis().SetTitleOffset(0.52); fb.GetYaxis().SetNdivisions(505); fb.GetXaxis().SetTitleOffset(1.15)
    ps.hline(1.0, 0, 180, style=2)
    for i, (name, rows) in enumerate(data["ranges"].items()):
        col = ps.palette(COLOUR[name])
        g = ROOT.TGraphAsymmErrors(len(rows))
        ps.keep(g)
        for j, r in enumerate(rows):
            lo, hi = r["theta_bin_deg"]
            x = 0.5 * (lo + hi) + OFFSET[name]
            p, d = r[k["paper"]], r[k["key"]]
            alts = list(r[k["var"]].values()) + [d]
            g.SetPoint(j, x, d / p)
            g.SetPointError(j, 0, 0, (d - min(alts)) / p, (max(alts) - d) / p)
        g.SetMarkerStyle(25); g.SetMarkerColor(col); g.SetLineColor(col); g.SetMarkerSize(1.1); g.SetLineWidth(2)
        g.Draw("P Z same")
    bot.RedrawAxis()
    ps.save(c, str(out / f"maia_{kind}"))


def main() -> None:
    src = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT
    out = Path(sys.argv[2]) if len(sys.argv) > 2 else src.parent / "plots"
    out.mkdir(parents=True, exist_ok=True)
    data = json.loads(src.read_text())
    for kind in KIND:
        plot(data, kind, out)


if __name__ == "__main__":
    main()
