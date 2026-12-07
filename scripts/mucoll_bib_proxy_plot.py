"""sigma(mu_cc) and sigma(mu_bb) against the first MAIA vertex layer's radius, with and without
the BIB track-loss proxy (designs/maia_radius_scan.txt, designs/maia_bib_proxy.txt).

Per channel, one plot:
- seed-1 points joined by lines (common random numbers across radii, so the trend is not noise):
  no BIB (the radius scan), BIB proxy with the power-law density, BIB proxy with the flux-model
  density. At 30 mm both proxies give the same card (density ratio 1), so the flux-model line
  joins its 26 mm point to the shared 30 mm run; it was not run at 40 mm.
- seeds 2-4 as open markers of the same colour, next to their radius.
No error bars: the bootstrap MC-statistics error (about 2 % of sigma) is shared by runs on the
same events and so says little about differences between them; the paired differences are in
scripts/mucoll_bib_proxy_compare.py.

    python3 scripts/mucoll_bib_proxy_plot.py
"""

from __future__ import annotations

import json
import os
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO))
sys.path.insert(0, str(Path.home() / ".claude/skills/physics-plots/scripts"))
import plotstyle as ps  # noqa: E402
import ROOT  # noqa: E402

from detopt.design import Design  # noqa: E402
from detopt.evaluate import run_name  # noqa: E402

N_EVENTS = 100000
RUNS = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))
MATERIAL, RESOLUTION = 0.2127, 5.0
BASELINE_MM = 30.0
SEEDS = (1, 2, 3, 4)
RADII = (26.0, 28.0, 30.0, 32.0, 34.0, 37.0, 40.0)
CURVES = (  # proxy, legend, Petroff colour, marker, line style
    ("", "no BIB", 1, 20, 1),
    ("powerlaw", "BIB proxy, power-law density", 3, 21, 1),
    ("flux", "BIB proxy, flux-model density", 2, 22, 2),
)


def result(radius: float, proxy: str, seed: int) -> dict | None:
    # At 30 mm both proxies render the same card; the flux model uses the power-law run there.
    if proxy == "flux" and radius == BASELINE_MM:
        proxy = "powerlaw"
    d = Design(radius, MATERIAL, RESOLUTION, collider="muon-collider", bib_proxy=proxy)
    f = RUNS / run_name(d, seed, N_EVENTS) / "result.json"
    return json.loads(f.read_text()) if f.exists() else None


def header(lines=(), size=0.034, y=0.875):
    ps.text(0.19, y, "#font[62]{Muon Collider}  #font[42]{Simulation}", size=size * 1.2)
    for i, ln in enumerate(lines):
        ps.text(0.19, y - (i + 1) * 1.45 * size, ln, size=size)


def plot(ch: str, out: Path) -> dict:
    key = f"sigma_mu_h{ch}"
    u, unit = (100, "%") if ch == "cc" else (1000, "10^{-3}")
    data = {p: {(r, s): res[key] for r in RADII for s in SEEDS if (res := result(r, p, s))}
            for p, *_ in CURVES}
    values = [u * v for d in data.values() for v in d.values()]
    lo, hi = min(values), max(values)
    span = hi - lo
    c = ps.canvas(f"bibproxy_{ch}")
    flav = "c#bar{c}" if ch == "cc" else "b#bar{b}"
    ymin, ymax = lo - 0.12 * span, hi + 1.05 * span
    ps.frame(24.5, 41.5, ymin, ymax, "Inner radius of first vertex layer [mm]",
             ps.fix(f"#sigma(#mu) for H #rightarrow {flav} [{unit}]"))
    ps.vline(BASELINE_MM, ymin, hi + 0.12 * span, style=3)
    ps.text(BASELINE_MM + 0.3, hi + 0.04 * span, "MAIA", size=0.03, color=ROOT.kGray + 2, ndc=False)
    leg = ps.legend(0.53, 0.555, 0.93, 0.735, size=0.031)
    summary = {}
    for (p, label, colour_index, marker, style) in CURVES:
        col = ps.palette(colour_index)
        pts = sorted((r, u * v) for (r, s), v in data[p].items() if s == 1)
        g = ROOT.TGraph(len(pts))
        for i, (r, v) in enumerate(pts):
            g.SetPoint(i, r, v)
        g.SetLineColor(col); g.SetMarkerColor(col); g.SetMarkerStyle(marker); g.SetMarkerSize(1.2)
        g.SetLineWidth(2); g.SetLineStyle(style)
        g.Draw("LP SAME"); ps.keep(g)
        rep = [(r, s, u * v) for (r, s), v in data[p].items() if s != 1]
        gs = ROOT.TGraph(len(rep))
        offset = {"": -0.35, "powerlaw": 0.0, "flux": 0.35}[p]
        for i, (r, s, v) in enumerate(rep):
            gs.SetPoint(i, r + offset, v)
        gs.SetMarkerStyle({20: 24, 21: 25, 22: 26}[marker]); gs.SetMarkerSize(0.9); gs.SetMarkerColor(col)
        if rep:
            gs.Draw("P SAME")
        ps.keep(gs)
        leg.AddEntry(g, label, "lp")
        summary[p or "none"] = {"seed1": pts, "other_seeds": rep}
    open_marker = ROOT.TGraph(); open_marker.SetMarkerStyle(24); open_marker.SetMarkerColor(ROOT.kGray + 2)
    ps.keep(open_marker)
    leg.AddEntry(open_marker, "seeds 2#minus4 (open)", "p")
    leg.Draw()
    header(("#sqrt{s} = 10 TeV, 10 ab^{-1}, MAIA (Delphes), seed 1 joined",
            "BIB proxy: track loss of MAIA at 30 mm, #propto hit density"))
    ROOT.gPad.RedrawAxis()
    ps.save(c, str(out / f"mucoll_bib_proxy_{ch}"))
    return summary


def main():
    ROOT.gROOT.SetBatch(True)
    out = RUNS / "mucoll_bib_proxy"
    out.mkdir(parents=True, exist_ok=True)
    for ch in ("cc", "bb"):
        s = plot(ch, out)
        for p, d in s.items():
            print(ch, p, " ".join(f"{r:.0f}:{v:.4f}" for r, v in d["seed1"]))
    print(f"plots in {out}")


if __name__ == "__main__":
    main()
