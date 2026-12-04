#!/usr/bin/env python3
"""Choose the five-layer design for the full-chain check and freeze difftracker's
prediction of its sigma(mu_cc) before it is run.

    python scripts/difftracker_prediction.py            # choose, predict, write
    python scripts/difftracker_prediction.py --check    # compare with the detopt results
    python scripts/difftracker_prediction.py --variant l23 [--check]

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

Variant l23 (after the first check measured about half the predicted gain): layers 2-3
upgraded as in the chosen design, layer 1 and layers 4-5 at the baseline. Its J change lies
inside the layer-1 scan range, so it tells the two explanations apart: (A) the response
flattens only beyond the scanned range, and the fitted slope holds here; (B) an upgrade of
layers 2-3 is worth less per unit of J than one of layer 1 (at the extreme, nothing). Frozen
in prediction_l23.json with both expectations; the paired comparison (same seeds as the
baseline) is the primary measurement. Designs in designs_vtx5_l23.txt.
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


def l23_design():
    from detopt.design import VERTEX_BASELINE
    first = json.loads((D / "prediction.json").read_text())
    up = Design(**first["chosen"]["design"]).layers()
    x, s = list(VERTEX_BASELINE["material_x0_percent"]), list(VERTEX_BASELINE["hit_resolution_um"])
    for k in (1, 2):
        x[k], s[k] = up[k][1], up[k][2]
    return Design.from_layers(VERTEX_BASELINE["radius_mm"], x, s), first


def freeze_l23(dest):
    import difftracker_physics_bridge as bridge
    from difftracker import vertex

    d, first = l23_design()
    fit = first["fit"]
    tracks = tuple(a[:bridge.N_TRACKS] for a in vertex.load_tracks(bridge.SPECTRUM, "charm"))
    j_base = bridge.impact_metrics(BASELINE.to_dict(), tracks)["J"]
    j = float(bridge.impact_metrics(d.to_dict(), tracks)["J"])
    dj = j - j_base
    # first check, paired by seed with the baseline: effective elasticity over L1-3
    ref = Design(**first["chosen"]["design"])
    m13 = paired(ref, first["prediction"]["n_seeds"], first["prediction"]["n_events"])
    b13 = np.log1p(m13["mean"]) / first["chosen"]["dJ"]
    b13_err = m13["err"] / abs(first["chosen"]["dJ"])
    out = {"rule": "fixed design: layers 2-3 as in prediction.json's chosen design, layers 1 and 4-5 baseline; "
                   "primary measurement: change paired by seed with baseline seeds 1..n_seeds, and its "
                   "effective elasticity ln(1+change)/dJ",
           "fit": fit, "J_baseline": float(j_base), "chosen": {"design": d.to_dict(), "J": j, "dJ": float(dj)},
           "first_check_paired": {**m13, "b_eff": float(b13), "b_eff_err": float(b13_err)},
           "expectations": {
               "A_slope_holds": {"b": fit["b"], "b_err": fit["b_err"], "relative_change": float(np.expm1(fit["b"] * dj)),
                                 "relative_change_err": float(abs(dj) * fit["b_err"])},
               "B_uniform_b_from_first_check": {"b": float(b13), "relative_change": float(np.expm1(b13 * dj))},
               "B_extreme_l23_worth_nothing": {"b": 0.0, "relative_change": 0.0}},
           "prediction": {"n_seeds": N_SEEDS, "n_events": N_EVENTS,
                          "expected_paired_error_rel": m13["err"],
                          "J_inside_scan_range": bool(fit["J_scan_range"][0] <= j <= fit["J_scan_range"][1])}}
    dest.write_text(json.dumps(out, indent=1))
    lines = [f"{d.inner_radius_mm:.9g} {d.material_x0_percent:.9g} {d.hit_resolution_um:.9g} seed={s} outer={format_outer_layers(d)}"
             for s in range(1, N_SEEDS + 1)]
    (D / "designs_vtx5_l23.txt").write_text("\n".join(lines) + "\n")
    print(json.dumps({k: out[k] for k in ("chosen", "first_check_paired", "expectations", "prediction")}, indent=1))
    print("runs:", ", ".join(run_name(d, s, N_EVENTS) for s in range(1, N_SEEDS + 1)))
    print("wrote", dest, "and", D / "designs_vtx5_l23.txt")


def paired(d, n_seeds, n_events, ref=BASELINE):
    """Mean relative change of design d against ref over the seeds both have, and its standard error."""
    r = []
    for s in range(1, n_seeds + 1):
        f, g = (RUNS / run_name(x, s, n_events) / "result.json" for x in (d, ref))
        if f.exists() and g.exists():
            r.append(json.loads(f.read_text())["sigma_mu_hcc"] / json.loads(g.read_text())["sigma_mu_hcc"] - 1)
    r = np.array(r)
    return {"n": int(len(r)), "per_seed": [float(v) for v in r], "mean": float(r.mean()) if len(r) else float("nan"),
            "err": float(r.std(ddof=1) / np.sqrt(len(r))) if len(r) > 1 else float("nan")}


def check_l23(pred):
    d = Design(**pred["chosen"]["design"])
    n, ne = pred["prediction"]["n_seeds"], pred["prediction"]["n_events"]
    m = paired(d, n, ne)
    if not m["n"]:
        sys.exit("no results yet")
    dj = pred["chosen"]["dJ"]
    b, b_err = np.log1p(m["mean"]) / dj, m["err"] / abs(dj)
    print(f"{m['n']} seeds, paired with the baseline: change {100 * m['mean']:+.2f} +- {100 * m['err']:.2f} %; "
          f"effective elasticity {b:.3f} +- {b_err:.3f}")
    for k, e in pred["expectations"].items():
        eb = e.get("b_err", 0.0)
        print(f"  {k}: b = {e['b']:.3f}, change {100 * e['relative_change']:+.2f} %; "
              f"measured b differs by {(b - e['b']) / np.hypot(b_err, eb):+.1f} sigma")
    ref = Design(**json.loads((D / "prediction.json").read_text())["chosen"]["design"])
    l1 = paired(ref, n, ne, ref=d)
    if l1["n"]:
        print(f"layers 1-3 vs layers 2-3 (the layer-1 upgrade on top), paired: {100 * l1['mean']:+.2f} +- {100 * l1['err']:.2f} %")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true")
    ap.add_argument("--variant", choices=("l23",))
    a = ap.parse_args()
    dest = D / ("prediction.json" if a.variant is None else f"prediction_{a.variant}.json")
    if a.variant == "l23":
        if a.check:
            return check_l23(json.loads(dest.read_text()))
        if dest.exists():
            sys.exit(f"{dest} exists: the prediction is frozen (delete it by hand to choose again)")
        return freeze_l23(dest)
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
    m = paired(d, p["n_seeds"], p["n_events"])
    if m["n"] > 1:
        print(f"paired by seed with the baseline (not in the frozen rule): {100 * m['mean']:+.2f} +- {100 * m['err']:.2f} %, "
              f"{(m['mean'] - p['relative_change']) / np.hypot(m['err'], p['sigma_mu_hcc_err_slope'] / p['sigma_mu_hcc_baseline_mean']):+.1f} sigma")


if __name__ == "__main__":
    main()
