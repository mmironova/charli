"""sigma(mu_cc) and sigma(mu_bb) against the inner radius of the first MAIA vertex layer.

Reads result.json of every line of a design file (default designs/maia_radius_scan.txt)
from $DETOPT_RUNS and draws, per channel:
- seed-1 points (common random numbers across radii) with the fit's MC-statistics error bars,
  joined by a line;
- the seed repeats (seed=N lines) as open markers next to their radius, and the seed-to-seed
  standard deviation as a grey band around the seed-1 point at that radius.

    python3 scripts/mucoll_radius_scan_plot.py [designs/maia_radius_scan.txt]
"""

from __future__ import annotations

import json
import os
import sys
from collections import defaultdict
from pathlib import Path

import numpy as np

REPO = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO))
sys.path.insert(0, str(Path.home() / ".claude/skills/physics-plots/scripts"))
import plotstyle as ps  # noqa: E402
import ROOT  # noqa: E402

from detopt.design import Design  # noqa: E402
from detopt.evaluate import run_name  # noqa: E402

N_EVENTS = 100000
RUNS = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))
BASELINE_MM = 30.0


def header(lines=(), size=0.034, y=0.875):
    ps.text(0.19, y, "#font[62]{Muon Collider}  #font[42]{Simulation}", size=size * 1.2)
    for i, ln in enumerate(lines):
        ps.text(0.19, y - (i + 1) * 1.45 * size, ln, size=size)


def load(design_file: Path):
    rows = []
    for line in design_file.read_text().splitlines():
        t = line.split()
        if not t:
            continue
        seed = next((int(x.split("=")[1]) for x in t[3:] if x.startswith("seed=")), 1)
        d = Design(*map(float, t[:3]), collider="muon-collider")
        f = RUNS / run_name(d, seed, N_EVENTS) / "result.json"
        if not f.exists():
            print(f"missing: {f}")
            continue
        r = json.loads(f.read_text())
        rows.append((d.inner_radius_mm, seed, r))
    return rows


def plot(rows, ch, out: Path):
    key = f"sigma_mu_h{ch}"
    u, unit = (100, "%") if ch == "cc" else (1000, "10^{-3}")  # keeps tick labels short
    main = sorted((r, res[key], res[f"{key}_mcstat"]) for r, s, res in rows if s == 1)
    seeds = defaultdict(list)
    for r, s, res in rows:
        seeds[r].append((s, res[key]))
    x = np.array([m[0] for m in main]); y = u * np.array([m[1] for m in main]); e = u * np.array([m[2] for m in main])
    allv = [u * v for r in seeds for _, v in seeds[r]] + list(y + e) + list(y - e)
    lo, hi = min(allv), max(allv)
    span = hi - lo
    c = ps.canvas(f"scan_{ch}")
    flav = "c#bar{c}" if ch == "cc" else "b#bar{b}"
    ps.frame(24.5, 41.5, lo - 0.25 * span, hi + 1.6 * span, "Inner radius of first vertex layer [mm]",
             ps.fix(f"#sigma(#mu) for H #rightarrow {flav} [{unit}]"))
    col = ps.palette(3 if ch == "cc" else 1)
    # seed spread: band of +-1 standard deviation around the seed-1 value, drawn first
    spread = {}
    for r, vals in seeds.items():
        if len(vals) > 1:
            v = u * np.array([b for _, b in vals]); sd = v.std(ddof=1); spread[r] = (v.mean() / u, sd / u)
            y1 = y[list(x).index(r)] if r in x else v.mean()
            b = ROOT.TBox(r - 0.6, y1 - sd, r + 0.6, y1 + sd); b.SetFillColor(ps.tint(9, 0.7)); b.Draw(); ps.keep(b)
    ps.vline(BASELINE_MM, lo - 0.25 * span, hi + 0.35 * span, style=3)
    ps.text(BASELINE_MM + 0.3, hi + 0.25 * span, "MAIA", size=0.03, color=ROOT.kGray + 2, ndc=False)
    g = ROOT.TGraphErrors(len(x))
    for i in range(len(x)):
        g.SetPoint(i, x[i], y[i]); g.SetPointError(i, 0, e[i])
    g.SetLineColor(col); g.SetMarkerColor(col); g.SetMarkerStyle(20); g.SetMarkerSize(1.2); g.SetLineWidth(2)
    g.Draw("LP SAME"); ps.keep(g)
    gs = ROOT.TGraph(); k = 0
    for r, vals in seeds.items():
        for s, v in vals:
            if s != 1:
                gs.SetPoint(k, r + 0.35 * (s - 2.5), u * v); k += 1
    gs.SetMarkerStyle(24); gs.SetMarkerSize(1.0); gs.SetMarkerColor(ROOT.kBlack)
    if k:
        gs.Draw("P SAME")
    ps.keep(gs)
    leg = ps.legend(0.55, 0.56, 0.93, 0.72, size=0.032)
    leg.AddEntry(g, "seed 1, MC stat. error", "lep")
    if k:
        leg.AddEntry(gs, "other seeds", "p")
        bx = ROOT.TBox(); bx.SetFillColor(ps.tint(9, 0.7)); ps.keep(bx); leg.AddEntry(bx, "#pm1 s.d. of seeds", "f")
    leg.Draw()
    header(("#sqrt{s} = 10 TeV, 10 ab^{-1}, MAIA (Delphes), no BIB",
            "0.213% X_{0}, 5 #mum per plane; tagger retrained per point"))
    ROOT.gPad.RedrawAxis()
    ps.save(c, str(out / f"mucoll_radius_scan_{ch}"))
    return main, spread


def main():
    design_file = Path(sys.argv[1]) if len(sys.argv) > 1 else REPO / "designs" / "maia_radius_scan.txt"
    ps.setup() if hasattr(ps, "setup") else None
    ROOT.gROOT.SetBatch(True)
    rows = load(design_file)
    out = RUNS / "mucoll_radius_scan"
    out.mkdir(parents=True, exist_ok=True)
    summary = {}
    for ch in ("cc", "bb"):
        m, sp = plot(rows, ch, out)
        summary[ch] = {"seed1": [{"r_mm": r, "sigma_mu": v, "mcstat": e} for r, v, e in m],
                       "seed_spread_pct": {str(r): {"mean": 100 * a, "sd": 100 * b} for r, (a, b) in sp.items()}}
        print(ch, " ".join(f"{r:.0f}:{100 * v:.4f}+-{100 * e:.4f}" for r, v, e in m))
        for r, (a, b) in sp.items():
            print(f"   seeds at {r:.0f} mm: mean {100 * a:.4f} %, sd {100 * b:.4f} %")
    (out / "scan.json").write_text(json.dumps(summary, indent=1))
    print(f"plots in {out}")


if __name__ == "__main__":
    main()
