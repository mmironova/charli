#!/usr/bin/env python3
"""Noise from tagger training alone: retrain the tagger with another seed on an existing
design's simulation and ntuples (same events, same smearing), then redo histograms and fit.

    ./run.sh python scripts/tagger_seed_test.py BASE_RUN_DIR TAGGER_SEED

Works in BASE_RUN_DIR_tagseed<N>/ (next to BASE_RUN_DIR, on scratch): sim/ and the per-sample
ntuple folders are symlinks to the base run, cutflows.json is rewritten for the new paths, and
the tagger, histograms and fit are new. The base run is not touched. Writes result_tagseed.json
there and a copy to $DETOPT_RUNS/_noise/<base name>_tagseed<N>_v<tagger version>.json.
"""

import json
import os
import sys
import time
from pathlib import Path

from detopt import analysis, fit, tagger


def main(base: Path, seed: int) -> dict:
    base = base.resolve()
    test = base.parent / f"{base.name}_tagseed{seed}"
    (test / "ntuples").mkdir(parents=True, exist_ok=True)
    if not (test / "sim").exists():
        (test / "sim").symlink_to(base / "sim")
    for sample in sorted(p for p in (base / "ntuples").iterdir() if p.is_dir()):
        link = test / "ntuples" / sample.name
        if not link.exists():
            link.symlink_to(sample)
    cutflows = json.loads((base / "ntuples" / "cutflows.json").read_text())
    prefix = str(base / "ntuples") + "/"
    (test / "ntuples" / "cutflows.json").write_text(json.dumps(
        {k.replace(prefix, str(test / "ntuples") + "/"): v for k, v in cutflows.items()}))

    files = sorted((test / "ntuples").glob("*/*.root"))
    start = time.monotonic()
    tagger.train_and_apply(files, test, seed)
    templates = analysis.make_histograms(test)
    res = fit.expected_uncertainty(templates)
    out = {"base": str(base), "tagger_seed": seed, "simulation_seed": json.loads((base / "result.json").read_text())["seed"],
           "tagger_version": tagger.TAGGER_VERSION, "sigma_mu_hcc": res["sigma_mu_hcc"], "sigma_mu_hcc_mcstat": res["sigma_mu_hcc_mcstat"],
           "per_channel": {c: v["sigma_mu_hcc"] for c, v in res["per_channel"].items()},
           "purity_edges": tagger.purity_edges(test), "wall_s": round(time.monotonic() - start, 1)}
    (test / "result_tagseed.json").write_text(json.dumps(out, indent=2))
    cfs = Path(os.environ["DETOPT_RUNS"]) / "_noise"
    cfs.mkdir(parents=True, exist_ok=True)
    (cfs / f"{base.name}_tagseed{seed}_v{tagger.TAGGER_VERSION}.json").write_text(json.dumps(out, indent=2))
    print(json.dumps(out, indent=2))
    return out


if __name__ == "__main__":
    main(Path(sys.argv[1]), int(sys.argv[2]))
