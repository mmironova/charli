#!/usr/bin/env python3
"""How well does difftracker's impact-parameter resolution predict sigma(mu_cc)?

    python scripts/difftracker_physics_bridge.py [N_EVENTS]

Reads every detopt result ($DETOPT_RUNS/r*/result.json, made by detopt.evaluate: Delphes,
retrained tagger, fit) with N_EVENTS events (default 500000) and the most common
simulation / analysis / tagger versions; seed 1 is the scan, seeds > 1 of a design are
repeats that measure the seed-to-seed scatter (sample and tagger training). For each
design, difftracker.full computes the geometric-mean sigma_d0 and sigma_z0 of the charm
track sample on the same rendered card (difftracker.idea_card.detector_for_design), i.e.
J of difftracker.vertex. Fits ln sigma(mu_cc) = a + b J (b: elasticity of sigma(mu_cc)
with respect to the impact-parameter resolution) on the layer-1 scan only, and compares the
residual scatter with the seed scatter. Five-layer designs (outer_layers set, the full-chain
check of scripts/difftracker_prediction.py) are kept out of the fit and drawn separately,
with the frozen prediction ($DETOPT_RUNS/_difftracker/prediction.json) if it exists.

Writes $DETOPT_RUNS/_difftracker/physics_bridge.json and .pdf/.png. Pure Python + JAX;
about a second per design on one core.
"""
import collections
import json
import os
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HERE))

import jax  # noqa: E402
import jax.numpy as jnp  # noqa: E402

from detopt.design import Design  # noqa: E402
from difftracker import full, vertex  # noqa: E402
from difftracker.idea_card import detector_for_design  # noqa: E402

RUNS = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))
SPECTRUM = RUNS / "_difftracker" / "track_spectrum.json"
N_TRACKS = 256
SERIES = ("#257de0", "#f47230")


def load_results(n_events):
    rows = []
    for f in sorted(RUNS.glob("r*/result.json")):
        d = json.loads(f.read_text())
        if d.get("n_events") == n_events and "sigma_mu_hcc" in d:
            rows.append(d)
    key = lambda d: (d["simulation_version"], d["analysis_version"], d["tagger"]["name"])  # noqa: E731
    common = collections.Counter(map(key, rows)).most_common(1)[0][0]
    return [d for d in rows if key(d) == common], common


def impact_metrics(design, tracks):
    pt, th, mass = tracks
    res = full.resolutions_batch_mass(detector_for_design(Design(**design)), pt, th, mass)
    ld0, lz0 = np.mean(np.log(np.asarray(res[:, 0]) * 1e6)), np.mean(np.log(np.asarray(res[:, 1]) * 1e6))
    return {"J": 0.5 * (ld0 + lz0), "gm_d0_um": float(np.exp(ld0)), "gm_z0_um": float(np.exp(lz0))}


def main(n_events=500000):
    rows, versions = load_results(n_events)
    tracks = tuple(a[:N_TRACKS] for a in vertex.load_tracks(SPECTRUM, "charm"))
    out = []
    for d in rows:
        m = impact_metrics(d["design"], tracks)
        out.append({"run_name": d["run_name"], "seed": d["seed"], "design": d["design"], **m,
                    "sigma_mu_hcc": d["sigma_mu_hcc"], "sigma_mu_hcc_mcstat": d["sigma_mu_hcc_mcstat"],
                    "beyond_baseline": d.get("beyond_baseline", False)})
    scan = [r for r in out if r["seed"] == 1 and not r["design"].get("outer_layers")]
    J = np.array([r["J"] for r in scan]); y = np.log([r["sigma_mu_hcc"] for r in scan])
    b, a = np.polyfit(J, y, 1)
    resid = y - (a + b * J)
    # seed scatter: designs with more than one seed
    by_design = collections.defaultdict(list)
    for r in out:
        if r["design"].get("outer_layers"):
            continue
        by_design[json.dumps(r["design"], sort_keys=True)].append(r)
    seed_sd = [float(np.std(np.log([r["sigma_mu_hcc"] for r in v]), ddof=1)) for v in by_design.values() if len(v) > 2]
    mcstat = float(np.median([r["sigma_mu_hcc_mcstat"] / r["sigma_mu_hcc"] for r in scan]))
    summary = {"versions": versions, "n_events": n_events, "n_designs": len(scan),
               "fit": {"a": float(a), "b_elasticity": float(b), "residual_rms_rel": float(np.std(resid, ddof=2)),
                       "pearson_r": float(np.corrcoef(J, y)[0, 1])},
               "seed_scatter_rel": seed_sd, "median_mcstat_rel": mcstat,
               "J_range": [float(J.min()), float(J.max())],
               "sigma_mu_range": [float(np.exp(y.min())), float(np.exp(y.max()))]}
    dest = RUNS / "_difftracker"
    (dest / "physics_bridge.json").write_text(json.dumps({"summary": summary, "rows": out}, indent=1))
    print(json.dumps(summary, indent=1))
    plot(scan, out, a, b, dest)
    print("wrote", dest / "physics_bridge.json")


def plot(scan, out, a, b, dest):
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt

    fig, ax = plt.subplots(figsize=(5.2, 3.8))
    x = np.array([r["gm_d0_um"] * r["gm_z0_um"] for r in scan]) ** 0.5
    y = np.array([r["sigma_mu_hcc"] for r in scan]) * 100
    e = np.array([r["sigma_mu_hcc_mcstat"] for r in scan]) * 100
    ax.errorbar(x, y, e, fmt="o", color=SERIES[0], ms=4, lw=1, label="detopt scan (seed 1, MC stat.)")
    rep = [r for r in out if r["seed"] > 1 and not r["design"].get("outer_layers")]
    if rep:
        ax.plot([np.sqrt(r["gm_d0_um"] * r["gm_z0_um"]) for r in rep], [r["sigma_mu_hcc"] * 100 for r in rep], "x",
                color=SERIES[1], ms=6, label="same design, seeds 2-6")
    xs = np.linspace(x.min(), x.max(), 50)
    ax.plot(xs, 100 * np.exp(a) * xs ** b, "-", color="0.4", lw=1.5, label=rf"$\sigma(\mu) \propto \bar\sigma^{{{b:.2f}}}$")
    vtx5 = [r for r in out if r["design"].get("outer_layers")]
    if vtx5:
        x5 = np.sqrt(vtx5[0]["gm_d0_um"] * vtx5[0]["gm_z0_um"])
        y5 = np.array([r["sigma_mu_hcc"] for r in vtx5]) * 100
        ax.errorbar([x5], [y5.mean()], [y5.std(ddof=1) / np.sqrt(len(y5))], fmt="s", color=SERIES[1], ms=5, lw=1,
                    label=f"five-layer design, mean of {len(y5)} seeds")
        pf = dest / "prediction.json"
        if pf.exists():
            pr = json.loads(pf.read_text())["prediction"]
            ax.errorbar([x5 * 0.985], [pr["sigma_mu_hcc"] * 100], [pr["sigma_mu_hcc_err_slope"] * 100], fmt="D",
                        mfc="none", color="0.25", ms=5, lw=1, label="frozen prediction (slope unc.)")
        xs = np.linspace(min(x.min(), x5), x.max(), 50)
        ax.plot(xs, 100 * np.exp(a) * xs ** b, ":", color="0.4", lw=1)
    ax.set_xlabel(r"difftracker geometric-mean $\sigma_{d_0,z_0}$, charm tracks [$\mu$m]")
    ax.set_ylabel(r"$\sigma(\mu_{c\bar c})$ [%]")
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    ax.grid(color="0.92", lw=0.6); ax.legend(fontsize=7, frameon=False)
    fig.tight_layout()
    for ext in ("pdf", "png"):
        fig.savefig(dest / f"physics_bridge.{ext}", dpi=200)


if __name__ == "__main__":
    main(*(int(x) for x in sys.argv[1:]))
