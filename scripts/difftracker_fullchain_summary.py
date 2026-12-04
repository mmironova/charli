#!/usr/bin/env python3
"""Full-chain results of the upgraded designs, paired by seed with the baseline.

    python scripts/difftracker_fullchain_summary.py

Designs (all at the baseline radii, 4 seeds, 500k events; detopt.evaluate): layer 1 only,
layers 2-3 only (prediction_l23.json) and layers 1-3 (prediction.json), each upgraded to
the chosen design's material and resolution. For each, the change of sigma(mu_cc) against
the baseline with the same seed (common random numbers), its standard error over seeds, the
effective elasticity ln(1 + change) / dJ with dJ from difftracker on the rendered card, and
the change the layer-1 scan slope predicts. Also the additivity check L1 + L2-3 - L1-3 and one
elasticity fitted to all paired points (through the origin; the error ignores that the
designs share baseline seeds). Writes $DETOPT_RUNS/_difftracker/fullchain_summary.json.
"""
import json
import os
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / "scripts"))

from detopt.design import BASELINE, VERTEX_BASELINE, Design  # noqa: E402
from detopt.evaluate import run_name  # noqa: E402

RUNS = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))
D = RUNS / "_difftracker"


def sigma(d, seeds, n_events):
    return np.array([json.loads((RUNS / run_name(d, s, n_events) / "result.json").read_text())["sigma_mu_hcc"]
                     for s in seeds])


def main():
    import difftracker_physics_bridge as bridge
    from difftracker import vertex

    first = json.loads((D / "prediction.json").read_text())
    n, ne = first["prediction"]["n_seeds"], first["prediction"]["n_events"]
    b_scan, b_scan_err = first["fit"]["b"], first["fit"]["b_err"]
    l13 = Design(**first["chosen"]["design"])
    up = l13.layers()
    l23 = Design(**json.loads((D / "prediction_l23.json").read_text())["chosen"]["design"])
    l1 = Design(up[0][0], up[0][1], up[0][2])  # three-parameter design: layers 2-5 at the baseline
    tracks = tuple(a[:bridge.N_TRACKS] for a in vertex.load_tracks(bridge.SPECTRUM, "charm"))
    j0 = bridge.impact_metrics(BASELINE.to_dict(), tracks)["J"]
    seeds = range(1, n + 1)
    base = sigma(BASELINE, seeds, ne)
    out, x, y = {"baseline": {"sigma_mu_hcc": base.tolist()}}, [], []
    rel = {}
    for name, d in (("L1", l1), ("L2-3", l23), ("L1-3", l13)):
        v = sigma(d, seeds, ne)
        r = v / base - 1
        dj = float(bridge.impact_metrics(d.to_dict(), tracks)["J"] - j0)
        m, e = float(r.mean()), float(r.std(ddof=1) / np.sqrt(len(r)))
        rel[name] = r
        x += [dj] * len(r); y += list(np.log(v / base))
        out[name] = {"run_name": run_name(d, 1, ne), "sigma_mu_hcc": v.tolist(), "dJ": dj, "paired_change": r.tolist(),
                     "mean": m, "err": e, "b_eff": float(np.log1p(m) / dj), "b_eff_err": float(e / abs(dj)),
                     "predicted_change_scan_slope": float(np.expm1(b_scan * dj))}
        print(f"{name:5s} dJ {dj:+.3f}: {100 * m:+.2f} +- {100 * e:.2f} %  (scan slope: {100 * np.expm1(b_scan * dj):+.2f} %), "
              f"b_eff {np.log1p(m) / dj:.3f} +- {e / abs(dj):.3f}")
    a = rel["L1"] + rel["L2-3"] - rel["L1-3"]
    out["additivity_L1+L23-L13"] = {"mean": float(a.mean()), "err": float(a.std(ddof=1) / np.sqrt(len(a)))}
    x, y = np.array(x), np.array(y)
    b = float(x @ y / (x @ x)); res = y - b * x
    eb = float(np.sqrt(res @ res / (len(y) - 1) / (x @ x)))
    out["common_b"] = {"b": b, "err_naive": eb, "scan_b": b_scan, "scan_b_err": b_scan_err,
                       "difference_sigma": float((b - b_scan) / np.hypot(eb, b_scan_err))}
    print(f"additivity L1 + L2-3 - L1-3: {100 * a.mean():+.2f} +- {100 * a.std(ddof=1) / np.sqrt(len(a)):.2f} %")
    print(f"common elasticity {b:.3f} +- {eb:.3f} (naive) vs scan slope {b_scan:.3f} +- {b_scan_err:.3f}: "
          f"{out['common_b']['difference_sigma']:+.1f} sigma")
    (D / "fullchain_summary.json").write_text(json.dumps(out, indent=1))
    print("wrote", D / "fullchain_summary.json")


if __name__ == "__main__":
    main()
