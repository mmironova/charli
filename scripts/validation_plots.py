#!/usr/bin/env python3
"""Validation plots for one design point, compared with the FCC note where it gives numbers.

    source /cvmfs/sft.cern.ch/lcg/views/LCG_106/x86_64-el9-gcc13-opt/setup.sh
    python3 scripts/validation_plots.py RUN_DIR OUT_DIR

RUN_DIR: the design's run directory (sim/manifest.json, ntuples/, hists/fit.json), e.g.
$SCRATCH/detopt-runs/<hash>. Uses the plot style in ~/.claude/skills/physics-plots.

Reference: A. Del Vecchio et al., "Measurement of Higgs boson hadronic decays at FCC-ee",
FCC note (2025), doi:10.17181/9pr7y-3v657. Numbers transcribed below with their table/figure.
"""

import glob
import json
import sys
from pathlib import Path

import numpy as np

REPO = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO))
sys.path.insert(0, str(Path.home() / ".claude/skills/physics-plots/scripts"))
import plotstyle as ps  # noqa: E402
import ROOT  # noqa: E402

from detopt import analysis, samples, tagger  # noqa: E402

LUMI_LINE = "#sqrt{s} = 240 GeV, 10.8 ab^{-1}"
DETECTOR_LINE = "IDEA, Delphes"

# ---------------------------------------------------------------- numbers from the note
# Table 3: Z(ll)H cutflow (yields at 10.8 ab^-1), steps as in analysis.py.
NOTE_LL_STEPS = ["all", "Z #rightarrow #font[12]{ll}", "m_{#font[12]{ll}}", "m_{recoil}", "lep. veto",
                 "d_{23,34} > 0"]
NOTE_LL_CUTFLOW = {
    "H_bb": [87599, 78728, 70832, 67630, 64531, 64531],
    "H_cc": [4348, 3906, 3514, 3356, 3325, 3325],
    "H_gg": [12313, 11058, 9948, 9502, 9495, 9495],
    "ZZ": [14677092, 1223530, 784799, 96931, 87009, 69857],
    "WW": [177535800, 1667859, 410769, 179156, 178913, 8072],
    "Zll": [146804400, 28920864, 12264100, 2014189, 2014187, 71760],
    "Zqq": [568662120, 304657, 16264, 3161, 2839, 2839],
}
# Fig. 19 (page 38): Z(nunu)H analysis II, % of each true process in the B/C/S/G-like categories.
NOTE_CONFUSION = {
    "H_bb": [97.6, 0.3, 0.0, 2.0], "H_cc": [0.2, 96.6, 0.7, 2.5], "H_gg": [2.0, 3.3, 7.2, 87.6],
    "H_tautau": [0.9, 65.6, 27.6, 5.9], "ZZ": [21.4, 21.3, 35.5, 21.8], "WW": [9.9, 44.5, 24.5, 21.1],
    "Zqq": [48.2, 26.4, 14.9, 10.6], "H_WW": [6.1, 44.7, 13.7, 35.5], "H_ZZ": [26.3, 21.0, 22.0, 30.6],
    "qqH": [31.2, 34.8, 7.5, 26.5],
}
# Table 5 (ll, with MC statistics) and Table 14 (nunu analysis II, without / with MC statistics), in %.
NOTE_SIGMA = {
    "ll": {"H_bb": 0.60, "H_cc": 3.47, "H_gg": 1.93, "H_WW": 1.49, "H_ZZ": 7.65},
    "nunu": {"H_bb": 0.26, "H_cc": 1.74, "H_gg": 0.90, "H_WW": 1.62, "H_ZZ": 16.74},
    "nunu_mc": {"H_bb": 0.33, "H_cc": 2.27, "H_gg": 0.94, "H_WW": 1.89, "H_ZZ": 19.83},
}

# ---------------------------------------------------------------- display groups
LATEX = {
    "H_bb": "ZH, H #rightarrow b#bar{b}", "H_cc": "ZH, H #rightarrow c#bar{c}", "H_gg": "ZH, H #rightarrow gg",
    "H_rest": "ZH, other H decays", "ZZ": "ZZ", "WW": "WW", "Zqq": "Z/#gamma* #rightarrow q#bar{q}",
    "Zll": "Z/#gamma* #rightarrow #font[12]{ll}", "nunuZ": "#nu_{e}#bar{#nu}_{e}Z", "qqH": "Z(q#bar{q})H",
}
GROUP = {"H_WW": "H_rest", "H_ZZ": "H_rest", "H_tautau": "H_rest", "H_other": "H_rest"}
STACK_ORDER = ["Zqq", "Zll", "nunuZ", "WW", "ZZ", "qqH", "H_rest", "H_gg", "H_bb", "H_cc"]
COLOR = {k: ps.hexcolor(v) for k, v in {
    "H_cc": "#bd1f01", "H_bb": "#3f90da", "H_gg": "#832db6", "H_rest": "#a96b59", "ZZ": "#ffa90e",
    "WW": "#94a4a2", "Zqq": "#92dadd", "Zll": "#b9ac70", "nunuZ": "#e76300", "qqH": "#717581"}.items()}
ROOT.TGaxis.SetMaxDigits(4)


def label(lines, x=0.2, y=0.87, size=0.04, step=0.06):
    """Label block, top left: 'FCC-ee Simulation', the detector and energy, then the given lines (not ATLAS)."""
    ps.text(x, y, "FCC-ee", size=0.05, font=62)
    ps.text(x + 0.145, y, "Simulation", size=0.05)
    yy = y - step
    for ln in [DETECTOR_LINE] + list(lines):
        ps.text(x, yy, ln, size=size)
        yy -= step
    return yy


# ---------------------------------------------------------------- data
def load(run_dir):
    """Selected events per channel, weighted as in the analysis (scored events only)."""
    man = json.loads((run_dir / "sim" / "manifest.json").read_text())
    meta = json.loads((run_dir / "hists" / "summary.json").read_text())["meta"]
    replaced = {s.overlaps for s in samples.SAMPLES if s.overlaps and s.name in man["samples"]}
    classes, flavours = analysis.category_config()
    detopt_scores = tagger.mode() != "stock"
    offsets = tagger.segment_offsets(run_dir) if detopt_scores else {}
    out = {}
    for ch in analysis.CHANNELS:
        parts = []
        for f in sorted(glob.glob(str(run_dir / "ntuples" / "*" / f"*_{ch}.root"))):
            sample = Path(f).parent.name
            if samples.BY_NAME[sample].role == "tagger":
                continue
            info = man["samples"][sample]
            w = info["effective_cross_section_pb"] * 1e3 * analysis.LUMI_FB / meta["scored_events"][sample]
            tf = ROOT.TFile.Open(f)
            n = tf.Get("events").GetEntries() if tf and tf.Get("events") else 0
            tf.Close()
            if n == 0:
                continue
            cols = [str(c) for c in ROOT.RDataFrame("events", f).GetColumnNames() if not str(c).endswith(("_trk", "_jet"))]
            d = {k: np.asarray(v) for k, v in ROOT.RDataFrame("events", f).AsNumpy(cols).items()}
            if detopt_scores:
                d.update(dict(np.load(tagger.score_path(run_dir, Path(f)))))
            proc = np.array([analysis.process_name(sample, int(h)) or "" for h in d["higgs_decay"]])
            if detopt_scores:  # never use the tagger's training events
                gen = offsets[tagger.ntuple_key(Path(f))] + d["event_in_file"].astype(np.int64)
                proc = np.where(tagger.training_mask(sample, gen), "", proc)
            if sample in replaced and "truth_mrec_vis" in d:  # region covered by the filtered sample
                proc = np.where(samples.passes_missing_filter(d["truth_mrec_vis"], d["truth_cos_vis"]), "", proc)
            d["process"], d["weight"] = proc, np.full(len(proc), w)
            parts.append({k: v[proc != ""] for k, v in d.items()})
        keys = set.intersection(*(set(p) for p in parts))
        ev = {k: np.concatenate([p[k] for p in parts]) for k in keys}
        ev["K"] = {c: ev[f"j1_{c}"] + ev[f"j2_{c}"] for c in classes}
        ev["category"] = analysis.categorise(ev["K"], classes, flavours)
        ev["group"] = np.array([GROUP.get(p, p) for p in ev["process"]])
        out[ch] = ev
    return out


# ---------------------------------------------------------------- plots
def stacked(ev, var, edges, xtitle, ytitle, lines, stem, mask=None, signal_scale=None):
    sel = np.ones(len(ev["weight"]), bool) if mask is None else mask
    hists = {}
    for g in STACK_ORDER:
        m = sel & (ev["group"] == g)
        if m.sum() == 0:
            continue
        h = ps.th1(f"{Path(stem).name}_{g}", edges, ev[var][m], ROOT.kBlack, weights=ev["weight"][m], width=1)
        h.SetFillColor(COLOR[g])
        hists[g] = h
    if not hists:
        print(f"skipped {stem}: no selected events")
        return 0.0
    stack = ROOT.THStack(f"st_{Path(stem).name}", "")
    for g, h in hists.items():
        stack.Add(h)
    ps.keep(stack)
    total = sum(h.Integral() for h in hists.values())
    top = max(stack.GetMaximum(), 1e-9)
    sig = None
    if signal_scale and "H_cc" in hists:
        sig = hists["H_cc"].Clone(f"{Path(stem).name}_ccline")
        sig.Scale(signal_scale); sig.SetFillStyle(0); sig.SetLineColor(COLOR["H_cc"]); sig.SetLineWidth(2)
        sig.SetLineStyle(2); ps.keep(sig)
    for logy, suffix in ((False, "_lin"), (True, "_log")):
        # A fresh canvas per version: Clear() would delete drawn objects Python still holds.
        c = ps.canvas(f"c_{Path(stem).name}{suffix}", logy=logy, left=0.17)
        # The stack draws its own axes: a multi-histogram THStack drawn "SAME" over a frame
        # segfaults in ROOT 6.32.
        stack.SetMinimum(top * 1e-5 if logy else 0)
        stack.SetMaximum(top * (3e4 if logy else (1.9 if len(hists) < 7 else 2.5)))
        stack.Draw("HIST")
        stack.GetXaxis().SetTitle(ps.fix(xtitle)); stack.GetYaxis().SetTitle(ps.fix(ytitle))
        stack.GetYaxis().SetTitleOffset(1.35)
        if sig is not None:
            sig.Draw("HIST SAME")
        c.RedrawAxis()
        label(lines)
        leg = ps.legend(0.64, 0.91 - 0.045 * (len(hists) + (sig is not None)), 0.93, 0.91, size=0.032)
        for g in reversed(list(hists)):
            leg.AddEntry(hists[g], LATEX[g], "f")
        if sig is not None:
            leg.AddEntry(sig, f"H #rightarrow c#bar{{c}} #times {signal_scale:g}", "l")
        leg.Draw()
        ps.save(c, f"{stem}{suffix}")
    return total


def score_plots(ev, out):
    sel = {g: ev["group"] == g for g in ("H_bb", "H_cc", "H_gg")}
    third = ("G", "g") if tagger.mode() == "stock" else ("L", "light")
    tag_line = "stock tagger" if tagger.mode() == "stock" else "detopt tagger"
    for cls, name in (("C", "c"), ("B", "b"), third):
        c = ps.canvas(f"c_K{cls}")
        hs = []
        for k, g in enumerate(("H_bb", "H_cc", "H_gg")):
            h = ps.th1(f"K{cls}_{g}", (40, 0, 2), ev["K"][cls][sel[g]], COLOR[g], weights=ev["weight"][sel[g]],
                       norm=True, style=[1, 1, 2][k],
                       xtitle=f"K_{{{name}}} = p_{{{name}}}(j_{{1}}) + p_{{{name}}}(j_{{2}})",
                       ytitle="Fraction of events / 0.05")
            hs.append(h)
        hs[0].Draw("HIST E")
        for h in hs[1:]:
            h.Draw("HIST E SAME")
        label([LUMI_LINE, f"Z(#nu#nu)H selection, {tag_line}"])
        leg = ps.legend(0.64, 0.75, 0.93, 0.91, size=0.035)
        for g, h in zip(("H_bb", "H_cc", "H_gg"), hs):
            leg.AddEntry(h, LATEX[g], "l")
        leg.Draw()
        ps.save_linlog(c, hs, f"{out}/score_K{cls}_nunu", lin_headroom=1.9, log_headroom=2000)


def confusion(ev, out):
    rows = list(NOTE_CONFUSION)
    cols = list(analysis.category_config()[1])
    # note Fig. 19 columns are B, C, S, G; for B/C/L categories, light = S + G
    note = {r: (v if cols == ["B", "C", "S", "G"] else [v[0], v[1], v[2] + v[3]]) for r, v in NOTE_CONFUSION.items()}
    nc = len(cols)
    ours, nmc = {}, {}
    for r in rows:
        m = (ev["process"] == r) & (ev["category"] >= 0)
        w = ev["weight"][m]
        fl = ev["category"][m] // 3
        tot = w.sum()
        ours[r] = [100 * w[fl == i].sum() / tot if tot > 0 else float("nan") for i in range(nc)]
        nmc[r] = int(m.sum())
    c = ps.canvas("c_conf", w=800, h=900, right=0.17, top=0.20, left=0.20, bottom=0.10)
    h = ROOT.TH2D("conf", "", nc, 0, nc, len(rows), 0, len(rows))
    h.SetDirectory(0); ps.keep(h)
    for i, cl in enumerate(cols):
        h.GetXaxis().SetBinLabel(i + 1, f"{cl}-like")
    for j, r in enumerate(reversed(rows)):
        h.GetYaxis().SetBinLabel(j + 1, ps.fix(LATEX.get(r, {"H_tautau": "ZH, H #rightarrow #tau#tau",
                                                              "H_WW": "ZH, H #rightarrow WW",
                                                              "H_ZZ": "ZH, H #rightarrow ZZ"}.get(r, r))))
        for i in range(nc):
            if np.isfinite(ours[r][i]):
                h.SetBinContent(i + 1, j + 1, max(ours[r][i], 1e-3))  # 0% cells still get a colour
    h.SetMinimum(0); h.SetMaximum(100); h.GetZaxis().SetTitle("Events in category [%]")
    h.GetXaxis().SetLabelSize(0.045); h.GetYaxis().SetLabelSize(0.033)
    h.GetZaxis().SetTitleSize(0.035); h.GetZaxis().SetLabelSize(0.035); h.GetZaxis().SetTitleOffset(1.35)
    ROOT.gStyle.SetPalette(ROOT.kBird); ROOT.gStyle.SetNumberContours(100)
    h.Draw("COLZ")
    for j, r in enumerate(reversed(rows)):
        for i in range(nc):
            v = ours[r][i]
            if not np.isfinite(v):
                ps.text(i + 0.5, j + 0.62, "no MC events", size=0.020, align=22, ndc=False, color=ROOT.kGray + 2)
                ps.text(i + 0.5, j + 0.30, f"note {note[r][i]:.1f}", size=0.020, align=22, ndc=False,
                        color=ROOT.kGray + 2)
                continue
            col = ROOT.kWhite if v < 30 else ROOT.kBlack
            star = "*" if nmc[r] < 50 else ""
            ps.text(i + 0.5, j + 0.62, f"{v:.1f}{star}", size=0.030, align=22, ndc=False, color=col)
            ps.text(i + 0.5, j + 0.30, f"note {note[r][i]:.1f}", size=0.020, align=22, ndc=False,
                    color=col)
    ps.text(0.20, 0.95, "FCC-ee", size=0.042, font=62)
    ps.text(0.345, 0.95, "Simulation", size=0.042)
    ps.text(0.20, 0.905, f"{DETECTOR_LINE}, {LUMI_LINE}, Z(#nu#nu)H selection", size=0.030)
    ps.text(0.20, 0.865, f"Share of each process in the {'/'.join(cols)}-like categories", size=0.032)
    ps.text(0.20, 0.825, "Large: this analysis; small: note Fig. 19.  * fewer than 50 MC events", size=0.024)
    ps.save(c, f"{out}/category_matrix_nunu")
    return ours, nmc


def cutflow_ll(summary, out):
    cf = summary["cutflow_weighted"]["ll"]
    steps = list(next(iter(cf.values())).keys())
    ours = {
        "H_bb": ["wzp6_ee_eeH_Hbb_ecm240", "wzp6_ee_mumuH_Hbb_ecm240"],
        "H_cc": ["wzp6_ee_eeH_Hcc_ecm240", "wzp6_ee_mumuH_Hcc_ecm240"],
        "H_gg": ["wzp6_ee_eeH_Hgg_ecm240", "wzp6_ee_mumuH_Hgg_ecm240"],
        "ZZ": ["p8_ee_ZZ_ecm240"], "WW": ["p8_ee_WW_ecm240"],
        "Zll": ["wzp6_ee_ee_Mee_30_150_ecm240", "wzp6_ee_mumu_ecm240"], "Zqq": ["p8_ee_Zqq_ecm240"],
    }
    values = {p: [sum(cf.get(s, {}).get(st, 0.0) for s in smp) for st in steps] for p, smp in ours.items()}
    for name, procs, lo, hi in (("signal", ["H_bb", "H_gg", "H_cc"], 1e3, 1e7),
                                ("background", ["ZZ", "WW", "Zll", "Zqq"], 1e3, 1e13)):
        c = ps.canvas(f"c_cf_{name}", logy=True)
        fr = ROOT.TH1F(f"cf_{name}", "", len(steps), 0, len(steps)); fr.SetDirectory(0); ps.keep(fr)
        for i, s in enumerate(NOTE_LL_STEPS):
            fr.GetXaxis().SetBinLabel(i + 1, ps.fix(s))
        fr.GetXaxis().SetLabelSize(0.050); fr.GetXaxis().LabelsOption("h"); fr.GetXaxis().SetLabelOffset(0.012)
        fr.SetMinimum(lo); fr.SetMaximum(hi); fr.GetYaxis().SetTitle("Events (10.8 ab^{-1})"); fr.SetStats(0)
        fr.Draw("AXIS")
        leg = ps.legend(0.62, 0.91 - 0.05 * (len(procs) + 1), 0.93, 0.91, size=0.034,
                        header="solid: ours, dashed: note")
        for k, p in enumerate(procs):
            x = np.arange(len(steps)) + 0.5
            nz = np.asarray(values[p]) > 0  # steps without any MC event are not drawn
            if not nz.any():
                continue
            g1 = ps.line(x[nz], np.asarray(values[p])[nz], COLOR[p], style=1, width=2, marker=20, msize=1.0)
            g2 = ps.line(x, NOTE_LL_CUTFLOW[p], COLOR[p], style=2, width=2, marker=24, msize=1.0)
            g1.Draw("LP SAME"); g2.Draw("LP SAME")
            leg.AddEntry(g1, LATEX[p], "lp")
        label([LUMI_LINE, "Z(#font[12]{ll})H, note Table 3"], x=0.20)
        leg.Draw()
        ps.save(c, f"{out}/cutflow_ll_{name}")
    return values


def sigma_plot(fit, out):
    pois = ["H_bb", "H_cc", "H_gg", "H_WW", "H_ZZ"]
    names = {"H_bb": "b#bar{b}", "H_cc": "c#bar{c}", "H_gg": "gg", "H_WW": "WW", "H_ZZ": "ZZ"}
    for ch, chlab in (("ll", "Z(#font[12]{ll})H"), ("nunu", "Z(#nu#nu)H")):
        c = ps.canvas(f"c_sig_{ch}", logy=True)
        fr = ROOT.TH1F(f"sig_{ch}", "", len(pois), 0, len(pois)); fr.SetDirectory(0); ps.keep(fr)
        for i, p in enumerate(pois):
            fr.GetXaxis().SetBinLabel(i + 1, ps.fix(f"H #rightarrow {names[p]}"))
        fr.GetXaxis().SetLabelSize(0.05)
        fr.SetMinimum(0.1); fr.SetMaximum(400); fr.GetYaxis().SetTitle("Expected #sigma(#mu) [%]"); fr.SetStats(0)
        fr.Draw("AXIS")
        x = np.arange(len(pois)) + 0.5
        ours = [100 * fit["per_channel"][ch]["sigma_mu"][p] for p in pois]
        g = ps.line(x - 0.12, ours, ROOT.kBlack, style=1, width=0, marker=20, msize=1.4); g.Draw("P SAME")
        leg = ps.legend(0.56, 0.74, 0.93, 0.91, size=0.032)
        leg.AddEntry(g, "This analysis (no MC stat.)", "p")
        if ch == "ll":
            n = ps.line(x + 0.12, [NOTE_SIGMA["ll"][p] for p in pois], ps.hexcolor("#bd1f01"), style=1, width=0,
                        marker=25, msize=1.4); n.Draw("P SAME")
            leg.AddEntry(n, "Note Table 5 (with MC stat.)", "p")
        else:
            n = ps.line(x + 0.06, [NOTE_SIGMA["nunu"][p] for p in pois], ps.hexcolor("#bd1f01"), style=1, width=0,
                        marker=25, msize=1.4); n.Draw("P SAME")
            m = ps.line(x + 0.18, [NOTE_SIGMA["nunu_mc"][p] for p in pois], ps.hexcolor("#3f90da"), style=1, width=0,
                        marker=26, msize=1.4); m.Draw("P SAME")
            leg.AddEntry(n, "Note Table 14 (no MC stat.)", "p")
            leg.AddEntry(m, "Note Table 14 (with MC stat.)", "p")
        label([LUMI_LINE, chlab], x=0.20)
        leg.Draw()
        ps.save(c, f"{out}/sigma_mu_{ch}")


def main(run_dir, out):
    run_dir, out = Path(run_dir), Path(out)
    out.mkdir(parents=True, exist_ok=True)
    ev = load(run_dir)
    summary = json.loads((run_dir / "hists" / "summary.json").read_text())
    fit = json.loads((run_dir / "hists" / "fit.json").read_text())
    ll, nn = ev["ll"], ev["nunu"]
    cch = analysis.FLAVOURS.index("C") * 3 + 2  # C-like, high purity
    stacked(ll, "m_recoil", (40, 120, 140), "m_{recoil} [GeV]", "Events / 0.5 GeV",
            [LUMI_LINE, "Z(#font[12]{ll})H selection"], f"{out}/mrecoil_ll", mask=ll["category"] >= 0)
    stacked(ll, "m_recoil", (20, 120, 140), "m_{recoil} [GeV]", "Events / 1 GeV",
            [LUMI_LINE, "Z(#font[12]{ll})H, C-like high purity"], f"{out}/mrecoil_ll_Chigh",
            mask=ll["category"] == cch)
    stacked(nn, "jj_mjj", (45, 60, 150), "m_{jj} [GeV]", "Events / 2 GeV",
            [LUMI_LINE, "Z(#nu#nu)H selection"], f"{out}/mjj_nunu", mask=nn["category"] >= 0, signal_scale=50)
    stacked(nn, "jj_mrec", (21, 40, 145), "m_{recoil}(jj) [GeV]", "Events / 5 GeV",
            [LUMI_LINE, "Z(#nu#nu)H selection"], f"{out}/mrec_nunu", mask=nn["category"] >= 0, signal_scale=50)
    stacked(nn, "jj_mjj", (45, 60, 150), "m_{jj} [GeV]", "Events / 2 GeV",
            [LUMI_LINE, "Z(#nu#nu)H, C-like high purity"], f"{out}/mjj_nunu_Chigh", mask=nn["category"] == cch)
    score_plots(nn, out)
    ours, nmc = confusion(nn, out)
    cf = cutflow_ll(summary, out)
    sigma_plot(fit, out)
    print("CONFUSION (ours | note; for B/C/L the note's S+G is shown as L):")
    for r in ours:
        print(f"  {r:9s} N_MC={nmc[r]:7d}  ours={[round(v, 1) for v in ours[r]]}  note={NOTE_CONFUSION[r]}")
    print("LL CUTFLOW final yields (ours | note):", {p: (round(v[-1]), NOTE_LL_CUTFLOW[p][-1]) for p, v in cf.items()})


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
