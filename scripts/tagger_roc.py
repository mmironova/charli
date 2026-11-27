#!/usr/bin/env python3
"""ROC curves of the detopt tagger and the stock FCC tagger on the same jets.

    source /cvmfs/sft.cern.ch/lcg/views/LCG_106/x86_64-el9-gcc13-opt/setup.sh
    python3 scripts/tagger_roc.py RUN_DIR OUT_DIR

RUN_DIR must have been made with DETOPT_TAGGER=detopt and DETOPT_STOCK_SCORES=1 (both
scores per jet). Jets: both jets of the scored (odd generator index) Z(nunu)H events
after the nunu selection, from the tagger's six training samples. Truth flavour = the
generated Higgs decay: b (H -> bb), c (H -> cc), light (H -> gg, ss, uu, dd; equal
numbers of events per sample before selection), tau (H -> tautau).

Discriminants D = p_x / (p_x + p_y), with p_light = p_uds + p_g for our tagger and
p_g + p_u + p_s + p_d for the stock tagger.
"""

import json
import sys
from pathlib import Path

import numpy as np

REPO = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO))
sys.path.insert(0, str(Path.home() / ".claude/skills/physics-plots/scripts"))
import plotstyle as ps  # noqa: E402
import ROOT  # noqa: E402

from detopt import tagger  # noqa: E402

PAIRS = [("c", "light"), ("c", "b"), ("b", "light"), ("b", "c"), ("c", "tau")]
WORKING_POINTS = {"c": (0.5, 0.7), "b": (0.7, 0.8)}
NAME = {"b": "b", "c": "c", "light": "light (udsg)", "tau": "#tau"}
FLAVOUR = {"B": "b", "C": "c", "Q": "light", "G": "light", "TAU": "tau"}


def load(run_dir: Path):
    offsets = tagger.segment_offsets(run_dir)
    ours, stock, flav = {k: [] for k in "bclt"}, {k: [] for k in "bclt"}, []
    for sample, label in tagger.TRAINING_SAMPLES.items():
        for nt in sorted((run_dir / "ntuples" / sample).glob(f"*_{tagger.TRAINING_CHANNEL}.root")):
            f = ROOT.TFile.Open(str(nt))
            n = f.Get("events").GetEntries() if f and f.Get("events") else 0
            f.Close()
            if n == 0:
                continue
            cols = ["event_in_file"] + [f"j{k}_{c}" for k in (1, 2) for c in tagger.STOCK_CLASSES]
            d = {k: np.asarray(v, dtype=float) for k, v in ROOT.RDataFrame("events", str(nt)).AsNumpy(cols).items()}
            s = dict(np.load(tagger.score_path(run_dir, nt)))
            gen = offsets[tagger.ntuple_key(nt)] + d["event_in_file"].astype(np.int64)
            keep = ~tagger.training_mask(sample, gen)
            for k in (1, 2):
                ours["b"].append(s[f"j{k}_B"][keep]); ours["c"].append(s[f"j{k}_C"][keep])
                ours["l"].append((s[f"j{k}_Q"] + s[f"j{k}_G"])[keep]); ours["t"].append(s[f"j{k}_TAU"][keep])
                stock["b"].append(d[f"j{k}_B"][keep]); stock["c"].append(d[f"j{k}_C"][keep])
                stock["l"].append((d[f"j{k}_G"] + d[f"j{k}_U"] + d[f"j{k}_S"] + d[f"j{k}_D"])[keep])
                stock["t"].append(d[f"j{k}_TAU"][keep])
                flav.append(np.full(int(keep.sum()), FLAVOUR[label]))
    cat = lambda x: {k: np.concatenate(v) for k, v in x.items()}  # noqa: E731
    return cat(ours), cat(stock), np.concatenate(flav)


def disc(p, sig, bkg):
    key = {"b": "b", "c": "c", "light": "l", "tau": "t"}
    return p[key[sig]] / np.maximum(p[key[sig]] + p[key[bkg]], 1e-12)


def main(run_dir, out):
    run_dir, out = Path(run_dir), Path(out)
    out.mkdir(parents=True, exist_ok=True)
    ours, stock, flav = load(run_dir)
    info = json.loads((run_dir / "tagged" / "training.json").read_text())
    counts = {f: int((flav == f).sum()) for f in ("b", "c", "light", "tau")}
    table = {"jets": counts, "training_jets": info["training_jets"],
             "train_seconds": round(info["train_seconds"], 1), "mistag": {}}
    colours = {"detopt": ps.hexcolor("#bd1f01"), "stock": ps.hexcolor("#3f90da")}
    for sig, bkg in PAIRS:
        ms, mb = flav == sig, flav == bkg
        c = ps.canvas(f"roc_{sig}_{bkg}", logy=True)
        fr = ps.frame(0.3, 1.0, 1e-4, 8, f"{NAME[sig]}-jet efficiency", f"{NAME[bkg]}-jet mistag rate")
        leg = ps.legend(0.52, 0.19, 0.93, 0.31, size=0.035)
        for name, p, style in (("detopt", ours, 1), ("stock", stock, 2)):
            dsc = disc(p, sig, bkg)
            es, eb = tagger.roc(dsc[ms], dsc[mb], n_points=400)
            sel = (es >= 0.3) & (eb > 0)
            g = ps.line(es[sel], eb[sel], colours[name], style=style, width=2)
            g.Draw("L SAME")
            leg.AddEntry(g, "detopt tagger (retrained)" if name == "detopt" else "stock FCC tagger", "l")
            for wp in WORKING_POINTS[sig]:
                table["mistag"][f"{name}: {sig} vs {bkg} at eff {wp}"] = round(tagger.mistag_at(es, eb, wp), 5)
        ps.text(0.20, 0.87, "FCC-ee", size=0.05, font=62)
        ps.text(0.345, 0.87, "Simulation", size=0.05)
        ps.text(0.20, 0.81, "IDEA, Delphes, baseline design", size=0.04)
        ps.text(0.20, 0.75, "#sqrt{s} = 240 GeV, Z(#nu#nu)H jets", size=0.04)
        leg.Draw()
        ps.save(c, f"{out}/roc_{sig}_vs_{bkg}")
    (out / "roc_summary.json").write_text(json.dumps(table, indent=2))
    print(json.dumps(table, indent=2))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
