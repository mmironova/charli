#!/usr/bin/env python3
"""Figures and tables of the five-layer optimisation (scripts/difftracker_optimise.py).

    python scripts/difftracker_fronts.py

Reads $DETOPT_RUNS/_difftracker/optimise/*.json and writes to $DETOPT_RUNS/_difftracker/fronts/:

- fronts.pdf/png: change of the geometric-mean impact-parameter resolution, exp(J - J0) - 1,
  against silicon area (radii free) and against technology effort (material and resolution
  free), for charm-decay and all tracks; thin-film layouts at their cost-equivalent area;
- allocations.pdf/png: per-layer radii, material and resolution along the fronts;
- thinfilm.pdf/png: thin-film layers at the baseline radii, against their material;
- elasticities.tex, full_grid.tex and summary.json (also printed).

Missing tasks are left out, so it can run while the job is going. Pure Python, seconds.
"""
import json
import os
from pathlib import Path

import numpy as np

RUNS = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))
SRC = RUNS / "_difftracker" / "optimise"
OUT = RUNS / "_difftracker" / "fronts"
SERIES = ("#257de0", "#f47230", "#00b894", "#f2a600")       # categorical slots 1-4, fixed order
LAYERS = ("#9dc8f7", "#6aabf1", "#338ced", "#2370cd", "#0f4a96")  # ordinal blue ramp, layer 1-5
TEXT2 = "#6b6b6b"
LAYER_NAMES = ("L1", "L2", "L3", "L4", "L5")


def load():
    return {p.stem: json.loads(p.read_text()) for p in sorted(SRC.glob("*.json"))}


def pct(j, j0):
    return 100 * (np.exp(np.asarray(j) - j0) - 1)


def series(res, prefix, tracks):
    rows = [v for k, v in res.items() if k.startswith(prefix) and k.endswith("_" + tracks)]
    key = "lam_area" if prefix.startswith(("area", "thinfilm")) else "lam_effort"
    return sorted(rows, key=lambda v: v[key]), key


def baseline_j(res, tracks):
    return res[f"sensitivity_{tracks}"]["baseline"]["J"] if f"sensitivity_{tracks}" in res else None


def style(ax):
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    ax.grid(color="0.92", lw=0.6)
    ax.tick_params(colors=TEXT2, labelsize=8)


def plot_fronts(res, plt):
    fig, axes = plt.subplots(1, 2, figsize=(9, 3.6))
    area0 = None
    for c, tracks, label in ((SERIES[0], "charm", "charm-decay tracks"), (SERIES[1], "all", "all tracks")):
        j0 = baseline_j(res, tracks)
        if j0 is None:
            continue
        rows, _ = series(res, "area_", tracks)
        if rows:
            area0 = area0 or rows[0]["area_m2"] / 1.0
            axes[0].plot([r["area_m2"] for r in rows], pct([r["metrics"]["J"] for r in rows], j0), "o-",
                         color=c, lw=2, ms=5, label=label)
        rows, _ = series(res, "effortup_", tracks)
        if rows:
            axes[1].plot([r["effort"] for r in rows], pct([r["metrics"]["J"] for r in rows], j0), "o-",
                         color=c, lw=2, ms=5, label=label)
    j0 = baseline_j(res, "charm")
    # all-thin-film layouts (+100 %) are in thinfilm.pdf; here they would squash the fronts
    for c, w, label in ((SERIES[2], "outer", "L4-5 thin film"),):
        rows, _ = series(res, f"thinfilm_{w}_", "charm")
        if rows and j0 is not None:
            axes[0].plot([r["weighted_area_m2"] for r in rows], pct([r["metrics"]["J"] for r in rows], j0), "s--",
                         color=c, lw=1.5, ms=5, label=label + " (cost-equiv. area)")
    if "sensitivity_charm" in res:
        from difftracker import vertex  # noqa: PLC0415
        a0 = float(vertex.silicon_area_m2(vertex.baseline_layout(), vertex.baseline_values()[0]))
        axes[0].plot([a0], [0], "*", color="k", ms=10, label="baseline")
        axes[1].plot([0], [0], "*", color="k", ms=10, label="baseline")
    axes[0].set_xlabel("vertex barrel sensor area [m$^2$]"); axes[0].set_xscale("log")
    axes[1].set_xlabel(r"technology effort $\sum \ln(\mathrm{baseline}/\mathrm{value})$")
    for ax, title in zip(axes, ("radii free (silicon-area cost)", "material and resolution free, upgrades only (effort cost)")):
        ax.set_ylabel(r"$\Delta$ geometric-mean $\sigma_{d_0,z_0}$ [%]"); ax.set_title(title, fontsize=9)
        ax.axhline(0, color="0.6", lw=0.8); style(ax); ax.legend(fontsize=7, frameon=False)
    fig.tight_layout()
    return fig


def plot_allocations(res, plt):
    fig, axes = plt.subplots(1, 3, figsize=(11, 3.4))
    rows, _ = series(res, "area_", "charm")
    if rows:
        lam = [max(r["lam_area"], 1e-3) for r in rows]
        for k in range(5):
            axes[0].plot(lam, [r["radius_mm"][k] for r in rows], "o-", color=LAYERS[k], lw=2, ms=4, label=LAYER_NAMES[k])
        axes[0].set_yscale("log"); axes[0].set_ylabel("radius [mm]")
        axes[0].set_xlabel(r"$\lambda_\mathrm{area}$ (0 shown at $10^{-3}$)")
    rows, _ = series(res, "effortup_", "charm")
    if rows:
        lam = [r["lam_effort"] for r in rows]
        for k in range(5):
            axes[1].plot(lam, [r["material_pct"][k] for r in rows], "o-", color=LAYERS[k], lw=2, ms=4, label=LAYER_NAMES[k])
            axes[2].plot(lam, [r["resolution_um"][k] for r in rows], "o-", color=LAYERS[k], lw=2, ms=4, label=LAYER_NAMES[k])
        axes[1].set_ylabel(r"material [% $X_0$]"); axes[2].set_ylabel(r"hit resolution [$\mu$m]")
        for ax in axes[1:]:
            ax.set_xlabel(r"$\lambda_\mathrm{effort}$"); ax.set_yscale("log")
    for ax in axes:
        ax.set_xscale("log"); style(ax)
    if rows:
        axes[0].legend(fontsize=7, frameon=False, ncol=1)
    fig.suptitle("per-layer allocation along the fronts, charm-decay tracks", fontsize=9)
    fig.tight_layout()
    return fig


def plot_thinfilm(res, plt):
    d = res.get("thinfilm_scan_charm")
    if d is None:
        return None
    fig, ax = plt.subplots(figsize=(5.2, 3.8))
    j0 = d["baseline"]["J"]
    styles = dict(zip(d["resolution_um"], ("-", "--", ":")))
    for c, (w, label) in zip(SERIES, (("l1", "L1"), ("inner", "L1-3"), ("outer", "L4-5"), ("all", "L1-5"))):
        for res_um, row in zip(d["resolution_um"], d["scan"][w]["metrics"]):
            ax.plot(d["material_pct"], pct([m["J"] for m in row], j0), styles[res_um], color=c, lw=2)
        ax.plot([], [], "-", color=c, lw=2, label=label + (" (on top of L1-3)" if w == "all" else ""))
    for res_um, ls in styles.items():
        ax.plot([], [], ls, color=TEXT2, lw=1.5, label=f"{res_um:g} $\\mu$m")
    tf = d["thin_film"]["material_x0_percent"]
    ax.axvline(tf, color="0.6", lw=0.8); ax.text(tf * 1.04, ax.get_ylim()[1] * 0.9, "projected\nthin film", fontsize=7, color=TEXT2)
    ax.axhline(0, color="0.6", lw=0.8)
    ax.set_xscale("log"); ax.set_xlabel(r"thin-film layer material [% $X_0$]")
    ax.set_ylabel(r"$\Delta$ geometric-mean $\sigma_{d_0,z_0}$ [%]")
    ax.set_title("thin-film layers at the baseline radii, charm-decay tracks", fontsize=9)
    style(ax); ax.legend(fontsize=7, frameon=False, ncol=2)
    fig.tight_layout()
    return fig


def elasticity_table(res):
    d = res.get("sensitivity_charm")
    if d is None:
        return None
    lines = [r"\begin{tabular}{l" + "r" * 5 + "}", r"\hline", " & " + " & ".join(LAYER_NAMES) + r" \\", r"\hline"]
    for q, qname in (("J", r"$J$"), ("gm_d0_um", r"$\sigma_{d_0}$"), ("gm_z0_um", r"$\sigma_{z_0}$")):
        for v, vname in (("radius", "radius"), ("material", "material"), ("resolution", "resolution")):
            e = d[f"elasticity_{q}"][v]
            lines.append(f"{qname}, {vname} & " + " & ".join(f"{x:+.3f}" for x in e) + r" \\")
        lines.append(r"\hline")
    lines.append(r"\end{tabular}")
    return "\n".join(lines)


def full_grid(res):
    rows = [v for k, v in res.items() if k.startswith("fullup_")]
    j0 = baseline_j(res, "charm")
    if not rows or j0 is None:
        return None, []
    rows.sort(key=lambda v: (v["lam_area"], v["lam_effort"]))
    out = [r"\begin{tabular}{rr r rrrrr rrrrr rrrrr}", r"\hline",
           r"$\lambda_A$ & $\lambda_E$ & $\Delta$ [\%] & \multicolumn{5}{c}{radius [mm]} & "
           r"\multicolumn{5}{c}{material [\% $X_0$]} & \multicolumn{5}{c}{resolution [$\mu$m]} \\", r"\hline"]
    summ = []
    for v in rows:
        dj = float(pct(v["metrics"]["J"], j0))
        out.append(f"{v['lam_area']:g} & {v['lam_effort']:g} & {dj:+.1f} & "
                   + " & ".join(f"{x:.1f}" for x in v["radius_mm"]) + " & "
                   + " & ".join(f"{x:.3f}" for x in v["material_pct"]) + " & "
                   + " & ".join(f"{x:.2f}" for x in v["resolution_um"]) + r" \\")
        summ.append({"lam_area": v["lam_area"], "lam_effort": v["lam_effort"], "delta_pct": dj,
                     "converged": v["converged"], **{k: v[k] for k in ("radius_mm", "material_pct", "resolution_um", "area_m2")}})
    out += [r"\hline", r"\end{tabular}"]
    return "\n".join(out), summ


def main():
    import sys
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt

    res = load()
    OUT.mkdir(parents=True, exist_ok=True)
    print(f"{len(res)} task results in {SRC}")
    for name, fig in (("fronts", plot_fronts(res, plt)), ("allocations", plot_allocations(res, plt)),
                      ("thinfilm", plot_thinfilm(res, plt))):
        if fig is not None:
            for ext in ("pdf", "png"):
                fig.savefig(OUT / f"{name}.{ext}", dpi=200)
            plt.close(fig)
    summary = {"tasks": sorted(res), "not_converged": sorted(k for k, v in res.items() if v.get("converged") is False)}
    tab = elasticity_table(res)
    if tab:
        (OUT / "elasticities.tex").write_text(tab + "\n")
    grid, summ = full_grid(res)
    if grid:
        (OUT / "full_grid.tex").write_text(grid + "\n")
        summary["full"] = summ
    for tracks in ("charm", "all"):
        j0 = baseline_j(res, tracks)
        for prefix in ("area_", "effortup_", "thinfilm_outer_", "thinfilm_all_"):
            rows, key = series(res, prefix, tracks)
            if rows and j0 is not None:
                summary[f"{prefix}{tracks}"] = [{key: r[key], "delta_pct": float(pct(r["metrics"]["J"], j0)),
                                                 "radius_mm": r["radius_mm"], "area_m2": r["area_m2"]} for r in rows]
                print(f"{prefix}{tracks}: " + ", ".join(f"{r[key]:g}: {float(pct(r['metrics']['J'], j0)):+.1f}% "
                                                        f"({r['area_m2']:.2f} m2)" for r in rows))
    if summary["not_converged"]:
        print("not converged:", ", ".join(summary["not_converged"]))
    (OUT / "summary.json").write_text(json.dumps(summary, indent=1))
    print("wrote", OUT)


if __name__ == "__main__":
    main()
