#!/usr/bin/env python3
"""difftracker.full against Delphes' own track errors over (particle, p, theta).

    python scripts/difftracker_delphes_grid.py [DELPHES_ERRORS_JSON]

Reads $DETOPT_RUNS/_difftracker/delphes_errors.json (scripts/delphes_error_grid.py, run
in the container), computes the same five errors with difftracker.full for the same
card, particle mass, p and theta, and writes the ratios to
$DETOPT_RUNS/_difftracker/delphes_grid.json and delphes_grid.png. Pure Python + JAX.
"""
import json
import os
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HERE))

import jax  # noqa: E402

from detopt.design import Design  # noqa: E402
from difftracker import full  # noqa: E402
from difftracker.idea_card import detector_for_design  # noqa: E402

RUNS = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))
MASS = {13: 0.1056583755, 211: 0.13957039}
# (label, index in full.resolutions, Delphes value from a track row and the field [T], in
# the same units). pT/pT is Delphes' ErrorC over the true half-curvature C = 0.2998 B / (2 pT)
# [1/mm]: Delphes' ErrorPT / PT divides by the smeared PT, off by up to a few % at low pT.
def _true_c_per_mm(t, b):
    return 0.2998 * b / (2 * t["p_gev"] * np.sin(np.radians(t["theta_deg"]))) / 1e3


QUANTITIES = (
    ("d0", 0, lambda t, b: t["ErrorD0"] * 1e-3),
    ("z0", 1, lambda t, b: t["ErrorDZ"] * 1e-3),
    ("pT/pT", 2, lambda t, b: t["ErrorC"] / _true_c_per_mm(t, b)),
    ("phi0", 3, lambda t, b: t["ErrorPhi"]),
    ("cot(theta)", 4, lambda t, b: t["ErrorCtgTheta"]),
)


def compare(ref):
    out = {}
    for name, block in ref["designs"].items():
        det = detector_for_design(Design(**block["design"]))
        f = jax.jit(lambda pt, th, m: full.resolutions(det, pt, th, m))
        rows = []
        for t in block["tracks"]:
            if t["n_tracks"] != 1:
                continue
            th = np.radians(t["theta_deg"])
            ana = np.array(f(t["p_gev"] * np.sin(th), th, MASS[t["pid"]]))
            row = {k: t[k] for k in ("pid", "p_gev", "theta_deg")}
            for label, i, get in QUANTITIES:
                ref_value = get(t, det.b_field)
                row[label] = {"analytic": float(ana[i]), "delphes": float(ref_value), "ratio": float(ana[i] / ref_value)}
            rows.append(row)
        out[name] = rows
    return out


def main(path=None):
    path = Path(path) if path else RUNS / "_difftracker" / "delphes_errors.json"
    res = compare(json.loads(path.read_text()))
    for name, rows in res.items():
        print(f"{name}: {len(rows)} tracks; |analytic / Delphes - 1|, max (median) over the grid")
        for label, _, _ in QUANTITIES:
            dev = np.abs(np.array([r[label]["ratio"] for r in rows]) - 1)
            worst = rows[int(np.argmax(dev))]
            print(f"  {label:11s} {dev.max():.4f} ({np.median(dev):.5f})   worst at pid {worst['pid']}, "
                  f"p {worst['p_gev']:g} GeV, theta {worst['theta_deg']:g} deg")
    dest = RUNS / "_difftracker"
    dest.mkdir(parents=True, exist_ok=True)
    stem = path.stem.replace("delphes_errors", "delphes_grid")  # delphes_errors_X -> delphes_grid_X
    (dest / f"{stem}.json").write_text(json.dumps(res, indent=1))
    plot(res, dest / f"{stem}.png")
    print("wrote", dest / f"{stem}.json", f"and {stem}.png")


def plot(res, path):
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt

    rows = res["baseline"] if "baseline" in res else next(iter(res.values()))
    momenta = sorted({r["p_gev"] for r in rows})
    colors = plt.cm.viridis(np.linspace(0, 0.9, len(momenta)))
    fig, axes = plt.subplots(2, len(QUANTITIES), figsize=(4 * len(QUANTITIES), 7), sharex=True)
    for j, (label, _, _) in enumerate(QUANTITIES):
        for p, c in zip(momenta, colors):
            sel = [r for r in rows if r["p_gev"] == p and r["pid"] == 13]
            th = [r["theta_deg"] for r in sel]
            axes[0, j].plot(th, [r[label]["delphes"] for r in sel], "x", color=c)
            axes[0, j].plot(th, [r[label]["analytic"] for r in sel], "-", color=c, label=f"{p:g} GeV")
            axes[1, j].plot(th, [r[label]["ratio"] for r in sel], "o-", color=c, ms=3)
        axes[0, j].set_yscale("log"); axes[0, j].set_title(rf"$\sigma$({label}), $\mu^-$, baseline")
        axes[1, j].set_ylim(0.98, 1.02); axes[1, j].axhline(1, color="0.5", lw=0.8)
        axes[1, j].set_xlabel(r"$\theta$ [deg]")
    axes[0, 0].legend(fontsize=7, title="lines: difftracker, x: Delphes", title_fontsize=7)
    axes[1, 0].set_ylabel("difftracker / Delphes")
    fig.tight_layout()
    fig.savefig(path, dpi=150)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else None)
