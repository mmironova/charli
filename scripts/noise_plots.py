#!/usr/bin/env python3
"""Plots of where the noise on sigma_mu_hcc comes from.

    source /cvmfs/sft.cern.ch/lcg/views/LCG_106/x86_64-el9-gcc13-opt/setup.sh
    python3 scripts/noise_plots.py [OUT_DIR]      # default $DETOPT_RUNS/_noise/plots

- noise_breakdown: sigma_mu_hcc of the baseline for every seed, at 1e5 and 5e5 events per
  sample; all seeds changed (events, smearing, tagger) against the tagger alone retrained
  on the same events (scripts/tagger_seed_test.py, slurm/tagger_seeds_node.sh).
- crn_radius_pairs: sigma_mu_hcc against the innermost radius (12.5, 13.7, 17.5 mm) at 1e5
  events, one line per seed: with common random numbers each seed's designs share events
  and smearing, so the lines run parallel.
"""

import json
import os
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path.home() / ".claude/skills/physics-plots/scripts"))
import plotstyle as ps  # noqa: E402
import ROOT  # noqa: E402

RUNS = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))
BASE = "r13.70mm_mat0.330pctX0_res3.00um_1f58ca"
RADII = {12.5: "r12.50mm_mat0.330pctX0_res3.00um_57afaf", 13.7: BASE, 17.5: "r17.50mm_mat0.330pctX0_res3.00um_128fb0"}
SIM_VERSION = 2  # common random numbers


def sigma(run: str) -> float | None:
    f = RUNS / run / "result.json"
    if not f.exists():
        return None
    r = json.loads(f.read_text())
    return 100 * r["sigma_mu_hcc"] if r.get("simulation_version") == SIM_VERSION else None


def seeds(run: str, n: int = 6) -> list[float]:
    vals = [sigma(run if s == 1 else f"{run}_seed{s}") for s in range(1, n + 1)]
    return [v for v in vals if v is not None]


def tagger_only(stem: str) -> list[float]:
    files = sorted((RUNS / "_noise").glob(f"{stem}_tagseed*_v5.json"))
    return [100 * json.loads(f.read_text())["sigma_mu_hcc"] for f in files]


def header(extra):
    ps.text(0.20, 0.87, "FCC-ee", size=0.05, font=62)
    ps.text(0.345, 0.87, "Simulation", size=0.05)
    ps.text(0.20, 0.81, ps.fix("IDEA, Delphes, #sqrt{s} = 240 GeV, Z(#nu#nu)H + Z(ll)H, H #rightarrow c#bar{c}"), size=0.036)
    ps.text(0.20, 0.755, ps.fix(extra), size=0.036)


def breakdown(out: Path):
    cols = [("10^{5} events", "all seeds", seeds(BASE)),
            ("10^{5} events", "tagger only", tagger_only(BASE)),
            ("5#times10^{5} events", "all seeds", seeds(f"{BASE}_n500k")),
            ("5#times10^{5} events", "tagger only", tagger_only(f"{BASE}_n500k"))]
    allv = np.concatenate([c[2] for c in cols])
    lo, hi = allv.min(), allv.max()
    span = hi - lo
    c = ps.canvas("c_noise", bottom=0.20)
    fr = ps.frame(0.5, len(cols) + 0.5, lo - 0.1 * span, lo + 1.1 * span / 0.62, "",
                  "Expected #sigma(#mu_{c#bar{c}}) [%]")
    fr.GetXaxis().SetLabelSize(0)
    fr.GetXaxis().SetNdivisions(0)
    rng = np.random.default_rng(1)
    for i, (events, what, v) in enumerate(cols):
        x0 = i + 1
        colour = ps.hexcolor("#3f90da" if what == "all seeds" else "#e76300")
        m, s = np.mean(v), np.std(v, ddof=1)
        ps.band([x0 - 0.3, x0 + 0.3], [m - s] * 2, [m + s] * 2, ps.tint("#3f90da" if what == "all seeds" else "#e76300", 0.75))
        ps.line([x0 - 0.3, x0 + 0.3], [m, m], colour, width=2)
        ps.line(x0 + rng.uniform(-0.15, 0.15, len(v)), np.array(v), colour, width=0, marker=20, msize=1.1)
        x_ndc = 0.16 + (1 - 0.16 - 0.05) * (i + 0.5) / len(cols)
        ps.text(x_ndc, 0.135, ps.fix(events), size=0.034, align=21)
        ps.text(x_ndc, 0.09, what, size=0.034, align=21)
        ps.text(x_ndc, 0.66, ps.fix(f"s = {s:.3f}%"), size=0.032, align=21, color=colour)
    header("Baseline design; band: mean #pm 1 standard deviation s")
    ps.save(c, f"{out}/noise_breakdown")


def radius_pairs(out: Path):
    data = {r: [sigma(run if s == 1 else f"{run}_seed{s}") for s in range(1, 7)] for r, run in RADII.items()}
    radii = sorted(data)
    vals = [v for r in radii for v in data[r] if v is not None]
    lo, hi = min(vals), max(vals)
    span = hi - lo
    c = ps.canvas("c_pairs")
    ps.frame(12.0, 18.0, lo - 0.1 * span, lo + 1.1 * span / 0.5, "Innermost layer radius [mm]",
             "Expected #sigma(#mu_{c#bar{c}}) [%]")
    leg = ps.legend(0.55, 0.60, 0.93, 0.73, size=0.032, ncol=3)
    for s in range(6):
        pts = [(r, data[r][s]) for r in radii if data[r][s] is not None]
        if len(pts) < 2:
            continue
        g = ps.line([p[0] for p in pts], [p[1] for p in pts], ps.palette(s + 1), width=2, marker=20, msize=1.0)
        leg.AddEntry(g, f"seed {s + 1}", "lp")
    header("10^{5} events per sample; common random numbers per seed")
    leg.Draw()
    ps.save(c, f"{out}/crn_radius_pairs")


def main():
    out = Path(sys.argv[1]) if len(sys.argv) > 1 else RUNS / "_noise" / "plots"
    out.mkdir(parents=True, exist_ok=True)
    breakdown(out)
    radius_pairs(out)


if __name__ == "__main__":
    main()
