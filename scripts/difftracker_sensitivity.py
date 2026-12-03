#!/usr/bin/env python3
"""Analytic sensitivities of the IDEA impact-parameter resolution to the three design
parameters, and analytic versions of the 1D scans in designs/scan.txt.

    python scripts/difftracker_sensitivity.py

At the baseline (detopt.design.BASELINE) and for each momentum (theta = 90 degrees):

- elasticity  E_x = d ln sigma_d0 / d ln x  for x = radius, material, resolution
  (a 1 % change of x changes sigma_d0 by E_x %), from JAX gradients;
- exchange rates: how much less material (% X0) or how much better hit resolution (um)
  buys the same sigma_d0 gain as moving the inner layer 1 mm inwards, at first order.

It also evaluates sigma_d0 at every design of designs/scan.txt, so the analytic trend
can sit next to sigma(mu_cc) from the same scan. Writes
$DETOPT_RUNS/_difftracker/sensitivity.json and sensitivity.png.
"""
import json
import os
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HERE))

import jax  # noqa: E402
import jax.numpy as jnp  # noqa: E402

from detopt.design import BASELINE, BOUNDS, EXTENDED_BOUNDS  # noqa: E402
from difftracker import resolutions  # noqa: E402
from difftracker.idea_card import idea_tracker, tracker_for_design  # noqa: E402

RUNS = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))
MOMENTA = (1.0, 2.0, 5.0, 10.0, 20.0, 50.0)
PARAMS = ("inner_radius_mm", "material_x0_percent", "hit_resolution_um")
LABEL = {"inner_radius_mm": "inner radius [mm]", "material_x0_percent": r"material [% X$_0$]",
         "hit_resolution_um": r"hit resolution [$\mu$m]"}


def scan_designs():
    rows = []
    for line in (HERE / "designs" / "scan.txt").read_text().splitlines():
        parts = line.split()
        if len(parts) >= 3 and "seed=" not in line:
            rows.append(tuple(float(x) for x in parts[:3]))
    return sorted(set(rows))


def main():
    base_trk = tracker_for_design(BASELINE)
    x0 = jnp.array([getattr(BASELINE, p) for p in PARAMS])

    def log_sigma(x, p):
        return jnp.log(resolutions(idea_tracker(*x, base=base_trk), p)[0])

    grad = jax.jit(jax.grad(log_sigma))
    sens = []
    for p in MOMENTA:
        g = np.array(grad(x0, p))           # d ln sigma / d x
        elasticity = g * np.array(x0)       # d ln sigma / d ln x
        sens.append({
            "p_gev": p,
            "sigma_d0_um": float(jnp.exp(log_sigma(x0, p))) * 1e6,
            "elasticity": dict(zip(PARAMS, elasticity.tolist())),
            # the sigma_d0 gain of 1 mm inwards, expressed in the other two parameters
            "material_reduction_pct_x0_per_mm": float(g[0] / g[1]),
            "resolution_gain_um_per_mm": float(g[0] / g[2]),
        })

    scans = []
    for x in scan_designs():
        row = dict(zip(PARAMS, x))
        row["sigma_d0_um"] = {str(p): float(resolutions(idea_tracker(*x, base=base_trk), p)[0]) * 1e6 for p in MOMENTA}
        scans.append(row)

    print(f"{'p':>5} {'sigma_d0':>9} {'E_radius':>9} {'E_mat':>7} {'E_res':>7} {'-%X0 per mm':>12} {'-um per mm':>11}")
    for s in sens:
        e = s["elasticity"]
        print(f"{s['p_gev']:5.0f} {s['sigma_d0_um']:9.2f} {e['inner_radius_mm']:9.3f} {e['material_x0_percent']:7.3f} "
              f"{e['hit_resolution_um']:7.3f} {s['material_reduction_pct_x0_per_mm']:12.3f} {s['resolution_gain_um_per_mm']:11.3f}")

    out = RUNS / "_difftracker"
    out.mkdir(parents=True, exist_ok=True)
    (out / "sensitivity.json").write_text(json.dumps({"baseline": BASELINE.to_dict(), "sensitivity": sens,
                                                      "scan": scans}, indent=2))
    plot(sens, base_trk, out / "sensitivity.png")
    print("wrote", out / "sensitivity.json", "and sensitivity.png")


def plot(sens, base_trk, path):
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt

    colors = plt.cm.viridis(np.linspace(0, 0.9, len(MOMENTA)))
    fig, axes = plt.subplots(1, 4, figsize=(18, 4.2))
    for ax, name in zip(axes[:3], PARAMS):
        lo, hi = EXTENDED_BOUNDS[name]
        grid = np.linspace(lo, hi, 40)
        for p, c in zip(MOMENTA, colors):
            base = float(resolutions(idea_tracker(*[getattr(BASELINE, q) for q in PARAMS], base=base_trk), p)[0])
            vals = []
            for v in grid:
                x = [v if q == name else getattr(BASELINE, q) for q in PARAMS]
                vals.append(float(resolutions(idea_tracker(*x, base=base_trk), p)[0]) / base)
            ax.plot(grid, vals, color=c, label=f"{p:g} GeV")
        ax.axvline(getattr(BASELINE, name), color="0.5", ls=":", lw=1)
        if BOUNDS[name][0] != lo:
            ax.axvspan(lo, BOUNDS[name][0], color="0.9", zorder=0)
        ax.set_xlabel(LABEL[name]); ax.set_ylabel(r"$\sigma_{d_0}$ / baseline")
    axes[0].legend(fontsize=7, title=r"$p$, $\theta=90^\circ$", title_fontsize=7)
    ax = axes[3]
    p = [s["p_gev"] for s in sens]
    for name, m in zip(PARAMS, ("o", "s", "^")):
        ax.plot(p, [s["elasticity"][name] for s in sens], marker=m, label=LABEL[name].split(" [")[0])
    ax.set_xscale("log"); ax.set_xlabel("p [GeV]"); ax.set_ylabel(r"elasticity $\partial\ln\sigma_{d_0}/\partial\ln x$")
    ax.axhline(0, color="0.6", lw=0.8); ax.legend(fontsize=8); ax.set_title("Sensitivity at the baseline")
    fig.tight_layout()
    fig.savefig(path, dpi=150)


if __name__ == "__main__":
    main()
