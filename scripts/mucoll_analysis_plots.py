#!/usr/bin/env python3
"""Plots documenting the 10 TeV muon collider WW-fusion H -> bb, cc analysis of one design.

    source /cvmfs/sft.cern.ch/lcg/views/LCG_106/x86_64-el9-gcc13-opt/setup.sh
    python3 scripts/mucoll_analysis_plots.py RUN_DIR [OUT_DIR]

RUN_DIR: a muon collider run directory ($DETOPT_SCRATCH_RUNS/<run_name>, with sim/, ntuples/,
tagged/, hists/). OUT_DIR default: $DETOPT_RUNS/<run_name>/plots.

mucoll_cutflow           weighted events after each selection step, per process (10 ab^-1)
mucoll_mjj_<category>    m_jj of the fit templates (exact fit weights), stacked by process:
                         all categories, B-like high, C-like high, C-like mid (lin, log)
mucoll_categories        expected events per tagger category, stacked by process, and the
                         H -> cc S / sqrt(B) per category
mucoll_roc_c, _b         detopt tagger on held-out jets of the training samples (odd
                         generator index), truth = generated Higgs decay; markers: the flat
                         working points of Forslund & Meade, arXiv:2203.09425 Sec. 2.2
mucoll_score_C, _B       summed per-event scores K = s(j1) + s(j2) of selected events, per
                         process (unit area), with the category purity edges
mucoll_results           sigma(mu) for H -> cc and H -> bb with published values
"""

import json
import os
import sys
from pathlib import Path

import numpy as np

REPO = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO))
sys.path.insert(0, str(Path.home() / ".claude/skills/physics-plots/scripts"))
import plotstyle as ps  # noqa: E402
import ROOT  # noqa: E402

from detopt import tagger  # noqa: E402

# Process groups (fit processes), stacked bottom to top.
PROCESSES = ["qqmumu", "qqmunu", "qqnunu", "H_other", "H_gg", "H_bb", "H_cc"]
LABEL = {"H_cc": "H #rightarrow c#bar{c}", "H_bb": "H #rightarrow b#bar{b}", "H_gg": "H #rightarrow gg",
         "H_other": "H #rightarrow other", "qqnunu": "q#bar{q}#nu#bar{#nu}", "qqmunu": "q#bar{q}'#mu#nu",
         "qqmumu": "q#bar{q}#mu^{+}#mu^{-}"}
COLOUR = {"H_cc": 3, "H_bb": 1, "H_gg": 2, "H_other": 9, "qqnunu": 6, "qqmunu": 5, "qqmumu": 8}
# Samples per process for the cut flow (ZZ fusion mumuH is all Higgs decays: own line).
CUTFLOW_SAMPLES = {"H_bb": ["mucoll_nunuH_Hbb"], "H_cc": ["mucoll_nunuH_Hcc"], "H_gg": ["mucoll_nunuH_Hgg"],
                   "H_other": ["mucoll_nunuH_Hother"], "ZZ fusion": ["mucoll_mumuH"],
                   "qqnunu": ["mucoll_nunuqq"], "qqmunu": ["mucoll_munuqq_lost", "mucoll_munuqq_vis"],
                   "qqmumu": ["mucoll_mumuqq"]}
STEP_LABEL = {"all": "generated", "no lepton with p > 20 GeV": "lepton veto",
              "two jets in 10-170 deg": "2 jets, 10#circ-170#circ", "jet pT > 40 GeV": "p_{T}^{j} > 40 GeV",
              "100 < m_jj < 150 GeV": "m_{jj} window"}
# Forslund & Meade (arXiv:2203.09425) Sec. 2.2: c tag flat 20 % with 1.3 % b and 0.66 % light
# mistag (ILC); b tag flat 50 % (CLIC tight) with 0.07-3 % c and 0.02-0.6 % light mistag.
FM_C = {"b": 0.013, "light": 0.0066}
FM_B = {"c": (0.0007, 0.03), "light": (0.0002, 0.006)}
# Published sigma(mu) (statistical, 10 ab^-1, one experiment).
PUBLISHED = {
    "cc": [("Forslund-Meade, WW+ZZ fusion", 0.040, "Delphes, no BIB"),
           ("Forslund-Meade, WW, N_{#mu} = 0", 0.036, "Delphes, no BIB")],
    "bb": [("Forslund-Meade, WW+ZZ fusion", 0.0021, "Delphes, no BIB"),
           ("Forslund-Meade, WW, N_{#mu} = 0", 0.0022, "Delphes, no BIB"),
           ("Andreetto et al., MUSIC", 0.0025, "full sim., with BIB")],
}
TRUTH = {"mucoll_nunuH_Hbb": "b", "mucoll_nunuH_Hcc": "c", "mucoll_nunuH_Hgg": "g",
         "mucoll_nunuH_Hlight": "uds", "mucoll_nunuH_Htautau": "tau"}


def header(lines=(), size=0.040, y=0.875):
    ps.text(0.19, y, "Muon Collider", size=size * 1.2, font=62)
    ps.text(0.19 + 0.255 * size / 0.04, y, "Simulation", size=size * 1.2)
    for i, ln in enumerate(lines):
        ps.text(0.19, y - (i + 1) * 1.45 * size, ln, size=size)


BASE = ("#sqrt{s} = 10 TeV, 10 ab^{-1}, MAIA (Delphes), no BIB",)


def colour(p):
    return ps.palette(COLOUR[p])


# --------------------------------------------------------------------------- inputs
def load_templates(run_dir: Path):
    d = np.load(run_dir / "hists" / "templates.npz", allow_pickle=False)
    meta = json.loads(str(d["meta"]))
    lo, hi, n = meta["binning"]["vbf"]["m_jj"]
    return {"bin": d["bin"], "weight": d["weight"], "process": d["process"], "meta": meta,
            "mjj": (lo, hi, int(n))}


def load_scores(run_dir: Path):
    """Held-out (scored) selected events: per sample, summed scores and per-jet scores."""
    out = {}
    for nt in sorted((run_dir / "ntuples").glob("*/*_vbf.root")):
        f = ROOT.TFile.Open(str(nt))
        n = f.Get("events").GetEntries() if f and f.Get("events") else 0
        f.Close()
        sp = tagger.score_path(run_dir, nt)
        if n == 0 or not sp.exists():
            continue
        s = dict(np.load(sp))
        ok = np.isfinite(s["j1_B"])  # training events are not scored
        rec = out.setdefault(nt.parent.name, {k: [] for k in ("j1", "j2", "K")})
        rec["j1"].append({c: s[f"j1_{c}"][ok] for c in tagger.CLASSES})
        rec["j2"].append({c: s[f"j2_{c}"][ok] for c in tagger.CLASSES})
        rec["K"].append({c: (s[f"j1_{c}"] + s[f"j2_{c}"])[ok] for c in tagger.CLASSES})
    merged = {}
    for sample, rec in out.items():
        merged[sample] = {k: {c: np.concatenate([r[c] for r in v]) for c in tagger.CLASSES} for k, v in rec.items()}
    return merged


# --------------------------------------------------------------------------- plots
def load_raw_cutflow(run_dir: Path) -> dict:
    """Unweighted MC counts per sample and selection step (all parts of the vbf channel)."""
    raw = {}
    for path, steps in json.loads((run_dir / "ntuples" / "cutflows.json").read_text()).items():
        p = Path(path)
        if not p.name.endswith("_vbf.root"):
            continue
        d = raw.setdefault(p.parent.name, {})
        for k, v in steps.items():
            d[k] = d.get(k, 0) + v
    return raw


def plot_cutflow(summary, raw, out):
    cf = summary["cutflow_weighted"]["vbf"]
    steps = list(next(iter(cf.values())).keys())
    c = ps.canvas("cutflow", logy=True, bottom=0.2, right=0.27)
    # y range from the plotted (summed) curves, not the individual samples
    vals = [v for samples in CUTFLOW_SAMPLES.values() for st in steps
            for v in [sum(cf[s][st] for s in samples)] if v > 0]
    fr = ps.frame(-0.5, len(steps) - 0.5, 0.3 * min(vals), ps.log_headroom(0.3 * min(vals), max(vals), 0.27),
                  "", "Events (10 ab^{-1})")
    for i, st in enumerate(steps):
        fr.GetXaxis().SetBinLabel(fr.GetXaxis().FindBin(i), ps.fix(STEP_LABEL.get(st, st)))
    fr.GetXaxis().SetLabelSize(0.040); fr.GetXaxis().LabelsOption("d")
    leg = ps.legend(0.745, 0.35, 0.99, 0.93, size=0.034)
    for name, samples in CUTFLOW_SAMPLES.items():
        y = [sum(cf[s][st] for s in samples) for st in steps]
        # MC statistical error: each sample has one weight per event, so sigma = value / sqrt(N_MC).
        ey = [np.sqrt(sum(cf[s][st] ** 2 / raw[s][st] for s in samples if raw[s].get(st, 0) > 0)) for st in steps]
        col = ps.palette(4) if name == "ZZ fusion" else colour(name)
        g = ROOT.TGraphErrors(len(steps)); ps.keep(g)
        for i, (v, e) in enumerate(zip(y, ey)):
            g.SetPoint(i, i, v); g.SetPointError(i, 0, e)
        g.SetLineColor(col); g.SetMarkerColor(col); g.SetLineWidth(2); g.SetLineStyle(2 if name == "ZZ fusion" else 1)
        g.SetMarkerStyle(20); g.SetMarkerSize(1.0)
        g.Draw("LP SAME")
        leg.AddEntry(g, "#mu#mu H (ZZ fusion)" if name == "ZZ fusion" else LABEL[name], "lp")
    header(BASE + ("#mu^{+}#mu^{-} #rightarrow #nu#bar{#nu}H, selection",), size=0.034)
    leg.Draw()
    ROOT.gPad.RedrawAxis()
    ps.save(c, str(out / "mucoll_cutflow"))


def stack_hists(t, cat_index, stem):
    lo, hi, n = t["mjj"]
    procs = t["meta"]["processes"]
    hists = {}
    for p in PROCESSES:
        sel = t["process"] == procs.index(p)
        b = t["bin"][sel]
        if cat_index is not None:
            m = (b // n) == cat_index
            b, w = b[m], t["weight"][sel][m]
        else:
            w = t["weight"][sel]
        h = ROOT.TH1D(f"{stem}_{p}", "", n, lo, hi)
        h.SetDirectory(0); h.Sumw2()
        for k, wk in zip(b % n, w):
            h.Fill(lo + (k + 0.5) * (hi - lo) / n, wk)
        h.SetFillColor(ps.tint(COLOUR[p], 0.15)); h.SetLineColor(colour(p)); h.SetLineWidth(1)
        hists[p] = ps.keep(h)
    return hists


def stat_band(hists, name):
    """Sum of the stacked histograms with their MC statistical errors, drawn as a hatched band."""
    band = None
    for h in hists:
        if band is None:
            band = h.Clone(name); band.SetDirectory(0)
        else:
            band.Add(h)
    band.SetFillStyle(3354); band.SetFillColor(ROOT.kGray + 2); band.SetLineWidth(0); band.SetMarkerSize(0)
    return ps.keep(band)


def plot_mjj(t, cat_name, cat_index, out):
    stem = "mucoll_mjj_" + (cat_name.replace("-like ", "_").replace(" ", "_") if cat_name else "all")
    hists = stack_hists(t, cat_index, stem)
    total = sum(h.Integral() for h in hists.values())
    cc = hists["H_cc"].Integral()
    tot_txt = f"{total / 1e6:.2f} #times 10^{{6}}" if total > 1e6 else f"{total / 1e3:.0f} #times 10^{{3}}"
    peak = max(sum(h.GetBinContent(i) for h in hists.values()) for i in range(1, hists["H_cc"].GetNbinsX() + 1))
    for logy in (False, True):
        # Linear plots in units of 10^k events (labels below 1000, no axis exponent next to the title).
        k = 3 * int(np.floor(np.log10(2.2 * peak) / 3)) if (not logy and 2.2 * peak >= 1e3) else 0  # frame top ~2x peak
        hs = {}
        for p in PROCESSES:
            h = hists[p].Clone(f"{hists[p].GetName()}_{logy}"); h.SetDirectory(0); h.Scale(10.0 ** -k)
            hs[p] = ps.keep(h)
        st = ROOT.THStack(f"{stem}_{logy}", "")
        for p in PROCESSES:
            st.Add(hs[p])
        ps.keep(st)
        c = ps.canvas(f"{stem}_{logy}", logy=logy)
        band = stat_band([hs[p] for p in PROCESSES], f"{stem}_{logy}_band")
        mx = max(band.GetBinContent(i) + band.GetBinError(i) for i in range(1, band.GetNbinsX() + 1))
        st.SetMaximum(mx * (100 if logy else 2.0)); st.SetMinimum(mx * 0.05 if logy else 0)
        st.Draw("HIST")
        band.Draw("E2 SAME")
        st.GetYaxis().SetTitleOffset(1.2)
        st.GetXaxis().SetTitle(ps.fix("m_{jj} [GeV]")); st.GetYaxis().SetTitle(ps.fix("Events / 5 GeV (10 ab^{-1})" + (f" [10^{{{k}}}]" if k else "")))
        leg = ps.legend(0.66, 0.46, 0.93, 0.92, size=0.036)
        for p in reversed(PROCESSES):
            leg.AddEntry(hs[p], LABEL[p], "f")
        leg.AddEntry(band, "MC stat. unc.", "f")
        leg.Draw()
        sig, fl = (hists["H_bb"].Integral(), "b#bar{b}") if (cat_name or "").startswith("B") else (cc, "c#bar{c}")
        header(BASE + (f"{cat_name or 'all categories'}: H #rightarrow {fl} {sig / total:.1%} of {tot_txt}",),
               size=0.034)
        ROOT.gPad.RedrawAxis()
        ps.save(c, str(out / f"{stem}_{'log' if logy else 'lin'}"))
    return cc, total - cc


def plot_categories(t, out):
    meta, (lo, hi, n) = t["meta"], t["mjj"]
    cats = meta["categories"]
    procs = meta["processes"]
    yields = {p: np.zeros(len(cats)) for p in PROCESSES}
    w2 = {p: np.zeros(len(cats)) for p in PROCESSES}
    for p in PROCESSES:
        sel = t["process"] == procs.index(p)
        np.add.at(yields[p], t["bin"][sel] // n, t["weight"][sel])
        np.add.at(w2[p], t["bin"][sel] // n, t["weight"][sel] ** 2)
    c = ROOT.TCanvas("categories", "", 800, 800)
    ps.keep(c)
    top = ROOT.TPad("cat_top", "", 0, 0.34, 1, 1); bot = ROOT.TPad("cat_bot", "", 0, 0, 1, 0.34)
    ps.keep(top, bot)
    for pad in (top, bot):
        pad.SetLeftMargin(0.15); pad.SetRightMargin(0.04)
    top.SetTopMargin(0.05); top.SetBottomMargin(0.02); bot.SetTopMargin(0.03); bot.SetBottomMargin(0.42)
    top.SetLogy(); top.Draw(); bot.Draw()
    top.cd()
    st = ROOT.THStack("catstack", "")
    cat_h = {}
    for p in PROCESSES:
        h = ROOT.TH1D(f"cat_{p}", "", len(cats), 0, len(cats)); h.SetDirectory(0)
        for i, v in enumerate(yields[p]):
            h.SetBinContent(i + 1, v); h.SetBinError(i + 1, np.sqrt(w2[p][i]))
        h.SetFillColor(ps.tint(COLOUR[p], 0.15)); h.SetLineColor(colour(p)); h.SetLineWidth(1)
        cat_h[p] = ps.keep(h)
        st.Add(h)
    ps.keep(st)
    tot = sum(yields.values())
    st.SetMinimum(0.3 * tot[tot > 0].min()); st.SetMaximum(ps.log_headroom(0.3 * tot[tot > 0].min(), tot.max(), 0.47))
    st.Draw("HIST")
    cat_band = stat_band([cat_h[p] for p in PROCESSES], "cat_band")
    cat_band.Draw("E2 SAME")
    st.GetXaxis().SetLabelSize(0); st.GetYaxis().SetTitle(ps.fix("Events (10 ab^{-1})"))
    st.GetYaxis().SetTitleSize(0.055); st.GetYaxis().SetLabelSize(0.05); st.GetYaxis().SetTitleOffset(1.25)
    leg = ps.legend(0.64, 0.60, 0.95, 0.93, size=0.038, ncol=2)
    for p in reversed(PROCESSES):
        leg.AddEntry(cat_h[p], LABEL[p], "f")
    leg.AddEntry(cat_band, "MC stat. unc.", "f")
    leg.Draw()
    header(("#sqrt{s} = 10 TeV, 10 ab^{-1}, MAIA, no BIB", "Tagger categories, 100 < m_{jj} < 150 GeV"),
           size=0.036, y=0.88)
    top.RedrawAxis()
    bot.cd()
    cc = yields["H_cc"]
    bk = np.maximum(tot - cc, 1e-9)
    sb = np.where(tot - cc > 0, cc / np.sqrt(bk), 0)
    var_s = w2["H_cc"]
    var_b = sum(w2[p] for p in PROCESSES if p != "H_cc")
    esb = np.sqrt(var_s / bk + cc ** 2 * var_b / (4 * bk ** 3))  # MC statistics of S and B
    fb = ROOT.TH1D("sb", "", len(cats), 0, len(cats)); fb.SetDirectory(0); ps.keep(fb)
    for i, v in enumerate(sb):
        fb.SetBinContent(i + 1, v); fb.SetBinError(i + 1, esb[i])
        fb.GetXaxis().SetBinLabel(i + 1, cats[i].replace("-like", ""))
    fb.SetFillColor(ps.tint(COLOUR["H_cc"], 0.15)); fb.SetLineColor(colour("H_cc"))
    fb.SetMaximum(1.3 * (sb + esb).max()); fb.SetMinimum(0)
    fb.Draw("HIST")
    fe = fb.Clone("sb_err"); fe.SetDirectory(0); ps.keep(fe)
    fe.SetLineColor(ROOT.kBlack); fe.SetMarkerSize(0); fe.SetFillStyle(0); fe.Draw("E1 SAME")
    fb.GetYaxis().SetTitle(ps.fix("H#rightarrowc#bar{c}: S/#sqrt{B}")); fb.GetYaxis().SetNdivisions(504)
    for ax in (fb.GetXaxis(), fb.GetYaxis()):
        ax.SetLabelSize(0.10); ax.SetTitleSize(0.10)
    fb.GetYaxis().SetTitleOffset(0.65); fb.GetXaxis().LabelsOption("v"); fb.GetXaxis().SetLabelSize(0.095)
    bot.RedrawAxis()
    ps.save(c, str(out / "mucoll_categories"))
    return {cats[i]: {p: float(yields[p][i]) for p in PROCESSES} for i in range(len(cats))}


def roc_points(sig, bkg, n=400):
    eff, mis = tagger.roc(sig, bkg, n_points=n)
    return eff, mis


FM_FLOOR = min(min(FM_C.values()), min(lo for lo, _ in FM_B.values()))  # lowest published point shown


def plot_roc(scores, flavour_sig, out):
    """Per-jet ROC curves for tagging flavour_sig ('c' or 'b') against the other flavours."""
    jets = {}
    for sample, fl in TRUTH.items():
        if sample in scores:
            jets[fl] = {c: np.concatenate([scores[sample]["j1"][c], scores[sample]["j2"][c]]) for c in tagger.CLASSES}
    S = "C" if flavour_sig == "c" else "B"
    bkgs = (["b", "uds", "g"] if flavour_sig == "c" else ["c", "uds", "g"])
    style = {"b": (1, 1), "c": (3, 1), "uds": (6, 2), "g": (2, 9)}
    name = {"b": "b jets", "c": "c jets", "uds": "light (uds) jets", "g": "gluon jets"}
    summary, curves = {}, []
    for b in bkgs:
        B = {"b": "B", "c": "C", "uds": "Q", "g": "G"}[b]
        disc_s = jets[flavour_sig][S] / np.maximum(jets[flavour_sig][S] + jets[flavour_sig][B], 1e-12)
        disc_b = jets[b][S] / np.maximum(jets[b][S] + jets[b][B], 1e-12)
        eff, mis = roc_points(disc_s, disc_b)
        sel = (eff >= 0.1) & (mis > 0)
        # Binomial MC statistical error of the mistag rate (N background jets).
        err = np.sqrt(mis * (1 - mis) / len(disc_b))
        curves.append((b, eff[sel], mis[sel], err[sel]))
        wp = 0.2 if flavour_sig == "c" else 0.5
        summary[f"{flavour_sig} vs {b} at eff {wp}"] = float(tagger.mistag_at(eff, mis, wp))
    # y range down to the lowest mistag rate shown (next decade below)
    ymin = 10.0 ** np.floor(np.log10(min(min(y.min(), FM_FLOOR) for _, _, y, _ in curves)))
    c = ps.canvas(f"roc_{flavour_sig}", logy=True)
    ps.frame(0.1, 1.0, ymin, 40, f"{flavour_sig}-jet efficiency", "Mistag rate")
    leg = (ps.legend(0.55, 0.17, 0.93, 0.38, size=0.034) if flavour_sig == "c"
           else ps.legend(0.19, 0.52, 0.50, 0.70, size=0.034))
    for b, x, y, e in curves:  # bands first, so that every line sits on top
        ps.band(x, np.maximum(y - e, 1.05 * ymin), y + e, ps.tint(style[b][0], 0.65))
    for b, x, y, e in curves:
        col, ls = style[b]
        g = ps.line(x, y, ps.palette(col), style=ls, width=2)
        leg.AddEntry(g, name[b], "l")
    # Forslund & Meade flat working points
    if flavour_sig == "c":
        gm = ROOT.TGraph(2)
        gm.SetPoint(0, 0.2, FM_C["b"]); gm.SetPoint(1, 0.2, FM_C["light"])
        gm.SetMarkerStyle(29); gm.SetMarkerSize(2.0); gm.SetMarkerColor(ROOT.kBlack); gm.Draw("P SAME")
        leg.AddEntry(gm, "Forslund-Meade", "p")
    else:
        for key, (lo, hi) in FM_B.items():
            ln = ROOT.TLine(0.5, lo, 0.5, hi); ln.SetLineWidth(5); ln.SetLineColor(ROOT.kBlack if key == "c" else ROOT.kGray + 1)
            ln.Draw(); ps.keep(ln)
        box = ROOT.TGraph(1); box.SetLineColor(ROOT.kBlack); box.SetLineWidth(5); ps.keep(box)
        box2 = ROOT.TGraph(1); box2.SetLineColor(ROOT.kGray + 1); box2.SetLineWidth(5); ps.keep(box2)
        leg_fm = ps.legend(0.55, 0.18, 0.93, 0.30, size=0.034)  # below the curves, right of the bars
        leg_fm.AddEntry(box, "Forslund-Meade, c jets", "l")
        leg_fm.AddEntry(box2, "Forslund-Meade, light jets", "l")
        leg_fm.Draw()
    ps.keep(gm if flavour_sig == "c" else box)
    other = "x" if flavour_sig == "c" else "x"
    header(BASE + ("Jets of selected #nu#bar{#nu}H events, held-out half",
                   f"D = p_{{{flavour_sig}}} / (p_{{{flavour_sig}}} + p_{{x}}), x = background flavour"), size=0.034)
    leg.Draw()
    ROOT.gPad.RedrawAxis()
    ps.save(c, str(out / f"mucoll_roc_{flavour_sig}"))
    return summary


def plot_scores(scores, cls, edges, out):
    groups = {"H_bb": ["mucoll_nunuH_Hbb"], "H_cc": ["mucoll_nunuH_Hcc"], "H_gg": ["mucoll_nunuH_Hgg"],
              "qqnunu": ["mucoll_nunuqq"], "qqmumu": ["mucoll_mumuqq"]}
    c = ps.canvas(f"score_{cls}")
    hists, mx = {}, 0
    for p, samples in groups.items():
        v = np.concatenate([scores[s]["K"][cls] for s in samples if s in scores])
        h = ps.th1(f"sc_{cls}_{p}", (40, 0.0, 2.0), v, colour(p), norm=True, width=2,
                   style=2 if p.startswith("qq") else 1)
        hists[p] = h
        mx = max(mx, max(h.GetBinContent(i) + h.GetBinError(i) for i in range(1, h.GetNbinsX() + 1)))
    first = True
    for p, h in hists.items():
        h.SetMaximum(1.75 * mx); h.SetMinimum(0)
        h.GetXaxis().SetTitle(ps.fix(f"K_{{{cls.lower()}}} = p_{{{cls.lower()}}}(j_{{1}}) + p_{{{cls.lower()}}}(j_{{2}})"))
        h.GetYaxis().SetTitle("Fraction of events / 0.05")
        h.Draw("HIST" if first else "HIST SAME"); first = False
        e = h.Clone(h.GetName() + "_err"); e.SetDirectory(0); ps.keep(e); e.SetLineStyle(1); e.Draw("E1 SAME")
    for e in edges:
        ps.vline(e, 0, 1.02 * mx, style=3)
    leg = ps.legend(0.68, 0.42, 0.93, 0.70, size=0.036)
    for p, h in hists.items():
        leg.AddEntry(h, LABEL[p], "l")
    leg.Draw()
    header(BASE + ("Selected events, held-out half", f"dotted: {cls}-like category edges"), size=0.034)
    ps.save(c, str(out / f"mucoll_score_{cls}"))


def plot_results(result, out):
    for ch in ("cc", "bb"):
        ours = (result[f"sigma_mu_h{ch}"], result[f"sigma_mu_h{ch}_mcstat"])
        rows = [("This study (retrained tagger, fit)", ours[0], ours[1], "MAIA Delphes, no BIB", True)]
        rows += [(name, v, 0.0, note, False) for name, v, note in PUBLISHED[ch]]
        n = len(rows)
        c = ps.canvas(f"results_{ch}", w=800, h=200 + 90 * n, left=0.40, right=0.05, top=0.30, bottom=0.25)
        hi = 1.35 * max(r[1] for r in rows) * 100
        fr = ROOT.TH2F(f"fr_{ch}", "", 10, 0, hi, n, 0, n); fr.SetStats(0); ps.keep(fr)
        for j, r in enumerate(rows):
            fr.GetYaxis().SetBinLabel(n - j, ps.fix(f"#splitline{{{r[0]}}}{{#scale[0.8]{{{r[3]}}}}}"))
        flav = "c#bar{c}" if ch == "cc" else "b#bar{b}"
        fr.GetXaxis().SetTitle(ps.fix(f"#sigma(#mu) for H #rightarrow {flav} [%]"))
        fr.GetYaxis().SetLabelSize(0.065 if n <= 3 else 0.055); fr.GetXaxis().SetLabelSize(0.065)
        fr.GetXaxis().SetTitleSize(0.065); fr.GetXaxis().SetTitleOffset(1.15); fr.GetXaxis().SetNdivisions(505)
        fr.Draw()
        col = colour("H_cc" if ch == "cc" else "H_bb")
        for j, r in enumerate(rows):
            g = ROOT.TGraphErrors(1); g.SetPoint(0, 100 * r[1], n - j - 0.5); g.SetPointError(0, 100 * r[2], 0)
            g.SetMarkerStyle(20 if r[4] else 25); g.SetMarkerSize(1.6 if r[4] else 1.4)
            g.SetMarkerColor(col if r[4] else ROOT.kBlack); g.SetLineColor(col if r[4] else ROOT.kBlack)
            g.SetLineWidth(2); g.Draw("P SAME"); ps.keep(g)
            fmt = ".2f" if ch == "cc" else ".3f"
            val = f"{100 * r[1]:{fmt}}" + (f" #pm {100 * r[2]:{fmt}}" if r[2] > 0 else "") + "%"
            ps.text(100 * (r[1] + r[2]) + 0.03 * hi, n - j - 0.5, ps.fix(val), size=0.05, align=12, ndc=False)
        ps.text(0.40, 0.90, "#font[62]{Muon Collider}  #font[42]{Simulation}", size=0.065)
        ps.text(0.40, 0.80, ps.fix("#sqrt{s} = 10 TeV, 10 ab^{-1}, statistical only"), size=0.05)
        ps.save(c, str(out / f"mucoll_results_{ch}"))


def main():
    ROOT.TGaxis.SetMaxDigits(4)  # 30000 -> 30 x 10^3, keeps the y labels clear of the title
    run_dir = Path(sys.argv[1]).resolve()
    out = Path(sys.argv[2]) if len(sys.argv) > 2 else \
        Path(os.environ.get("DETOPT_RUNS", REPO.parent / "outputs")) / run_dir.name / "plots"
    out.mkdir(parents=True, exist_ok=True)
    t = load_templates(run_dir)
    summary = json.loads((run_dir / "hists" / "summary.json").read_text())
    result = json.loads((run_dir / "result.json").read_text())
    scores = load_scores(run_dir)
    edges = t["meta"]["purity_edges"]
    notes = {}
    plot_cutflow(summary, load_raw_cutflow(run_dir), out)
    for name in (None, "B-like high", "C-like high", "C-like mid"):
        idx = None if name is None else t["meta"]["categories"].index(name)
        notes[name or "all"] = plot_mjj(t, name, idx, out)
    notes["categories"] = plot_categories(t, out)
    notes["roc"] = {**plot_roc(scores, "c", out), **plot_roc(scores, "b", out)}
    for cls in ("C", "B"):
        plot_scores(scores, cls, edges[cls], out)
    plot_results(result, out)
    (out / "mucoll_plots_summary.json").write_text(json.dumps(notes, indent=1, default=str))
    print(json.dumps(notes["roc"], indent=1))
    print("plots in", out)


if __name__ == "__main__":
    main()
