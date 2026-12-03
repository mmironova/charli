#!/usr/bin/env python3
"""Choose the five-layer design for the full-chain check and freeze difftracker's
prediction of its sigma(mu_cc) before it is run.

    python scripts/difftracker_prediction.py            # choose, predict, write
    python scripts/difftracker_prediction.py --check    # compare with the detopt results

Rule (fixed before the results are known; see paper/README.md): among the upgrades-only
effort optima at the baseline radii (effortup_<lam>_charm, scripts/difftracker_optimise.py),
take the one with the largest predicted gain; it must be at least MIN_GAIN, or the check
is not run (4 seeds resolve about 3 %). Prediction: the detopt scan's relation
ln sigma(mu_cc) = a + b J (scripts/difftracker_physics_bridge.py, 51 layer-1 designs, 500k
events) applied to the change of J from the baseline, J evaluated on the card detopt will
render for the design: sigma_pred = (mean of the baseline seeds) * exp(b * dJ), with the
fit's slope uncertainty. Expected measurement error of the comparison: seed scatter /
sqrt(n) for the design (N_SEEDS) and the baseline (its seeds).

Writes $DETOPT_RUNS/_difftracker/prediction.json (refuses to overwrite: delete it by hand to
choose again) and designs_vtx5.txt for slurm/evaluate_node.sh (DETOPT_N_EVENTS=500000).
"""
import argparse
import json
import os
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / "scripts"))

from detopt.design import BASELINE, Design, format_outer_layers  # noqa: E402
from detopt.evaluate import run_name  # noqa: E402

RUNS = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))
D = RUNS / "_difftracker"
MIN_GAIN = 0.03
N_SEEDS = 4
N_EVENTS = 500000


def bridge_fit():
    rows = json.loads((D / "physics_bridge.json").read_text())["rows"]
    scan = [r for r in rows if r["seed"] == 1]
    J = np.array([r["J"] for r in scan]); y = np.log([r["sigma_mu_hcc"] for r in scan])
    (b, a), cov = np.polyfit(J, y, 1, cov=True)
    base = [r for r in rows if Design(**r["design"]).hash == BASELINE.hash]
    return {"a": float(a), "b": float(b), "b_err": float(np.sqrt(cov[0, 0])), "J_scan_range": [float(J.min()), float(J.max())],
            "baseline_seeds": sorted(r["seed"] for r in base),
            "baseline_sigma_mu": [r["sigma_mu_hcc"] for r in sorted(base, key=lambda r: r["seed"])]}


def choose(fit):
    import difftracker_physics_bridge as bridge
    from difftracker import vertex

    tracks = tuple(a[:bridge.N_TRACKS] for a in vertex.load_tracks(bridge.SPECTRUM, "charm"))
    j_base = bridge.impact_metrics(BASELINE.to_dict(), tracks)["J"]
    candidates = []
    for p in sorted((D / "optimise").glob("effortup_*_charm.json")):
        r = json.loads(p.read_text())
        d = Design.from_layers(r["radius_mm"], r["material_pct"], r["resolution_um"])
        m = bridge.impact_metrics(d.to_dict(), tracks)  # on the card detopt will render
        candidates.append({"task": p.stem, "lam_effort": r["lam_effort"], "converged": bool(r["converged"]),
                           "design": d.to_dict(), "J": float(m["J"]), "dJ": float(m["J"] - j_base),
                           "gain": float(1 - np.exp(fit["b"] * (m["J"] - j_base)))})
    best = max(candidates, key=lambda c: c["gain"])
    return best, candidates, j_base


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true")
    a = ap.parse_args()
    dest = D / "prediction.json"
    if a.check:
        return check(json.loads(dest.read_text()))
    if dest.exists():
        sys.exit(f"{dest} exists: the prediction is frozen (delete it by hand to choose again)")
    fit = bridge_fit()
    best, candidates, j_base = choose(fit)
    base = np.array(fit["baseline_sigma_mu"])
    seed_sd = float(np.std(np.log(base), ddof=1))
    pred = float(base.mean() * np.exp(fit["b"] * best["dJ"]))
    pred_err = float(pred * fit["b_err"] * abs(best["dJ"]))
    meas_err = float(seed_sd * np.sqrt(1 / N_SEEDS + 1 / len(base)))
    out = {"rule": "largest predicted gain among effortup_<lam>_charm (baseline radii, upgrades only); "
                   f"run only if gain >= {MIN_GAIN}",
           "fit": fit, "J_baseline": float(j_base), "chosen": best, "candidates": candidates,
           "prediction": {"sigma_mu_hcc_baseline_mean": float(base.mean()), "sigma_mu_hcc": pred,
                          "sigma_mu_hcc_err_slope": pred_err, "relative_change": float(pred / base.mean() - 1),
                          "expected_measurement_error_rel": meas_err, "seed_scatter_rel": seed_sd,
                          "n_seeds": N_SEEDS, "n_events": N_EVENTS,
                          "J_inside_scan_range": bool(fit["J_scan_range"][0] <= best["J"] <= fit["J_scan_range"][1])},
           "run": bool(best["gain"] >= MIN_GAIN)}
    dest.write_text(json.dumps(out, indent=1))
    d = Design(**best["design"])
    lines = [f"{d.inner_radius_mm:.9g} {d.material_x0_percent:.9g} {d.hit_resolution_um:.9g} seed={s} outer={format_outer_layers(d)}"
             for s in range(1, N_SEEDS + 1)]
    (D / "designs_vtx5.txt").write_text("\n".join(lines) + "\n")
    print(json.dumps({k: out[k] for k in ("chosen", "prediction", "run")}, indent=1, default=str))
    print("runs:", ", ".join(run_name(d, s, N_EVENTS) for s in range(1, N_SEEDS + 1)))
    print("wrote", dest, "and", D / "designs_vtx5.txt")


def check(pred):
    d = Design(**pred["chosen"]["design"])
    got = []
    for s in range(1, pred["prediction"]["n_seeds"] + 1):
        f = RUNS / run_name(d, s, pred["prediction"]["n_events"]) / "result.json"
        if f.exists():
            got.append(json.loads(f.read_text())["sigma_mu_hcc"])
    if not got:
        sys.exit("no results yet")
    base = np.array(pred["fit"]["baseline_sigma_mu"])
    meas = float(np.mean(got) / base.mean() - 1)
    p = pred["prediction"]
    err = p["seed_scatter_rel"] * np.sqrt(1 / len(got) + 1 / len(base))
    tot = np.hypot(err, p["sigma_mu_hcc_err_slope"] / p["sigma_mu_hcc_baseline_mean"])
    print(f"{len(got)} seeds: measured change {100 * meas:+.2f} +- {100 * err:.2f} %, "
          f"predicted {100 * p['relative_change']:+.2f} +- {100 * p['sigma_mu_hcc_err_slope'] / p['sigma_mu_hcc_baseline_mean']:.2f} %; "
          f"difference {(meas - p['relative_change']) / tot:+.1f} sigma")


if __name__ == "__main__":
    main()
