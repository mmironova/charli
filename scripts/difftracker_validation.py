#!/usr/bin/env python3
"""Analytic (difftracker) vs Delphes vs Geant4 transverse impact-parameter resolution.

    python scripts/difftracker_validation.py [D0_RESOLUTION_JSON]

For each design in fullsim/designs.txt and each muon momentum of fullsim/gun.py, the
analytic sigma(d0) is computed for theta uniform in the gun's range (the 68 % half-width
of the resulting Gaussian mixture, like fullsim/fit.py's width68), for the full IDEA
card and for the "vtxwrap" variant (drift chamber as material only).

If $DETOPT_RUNS/_fullsim/d0_resolution.json (fullsim/fit.py) exists, or a path is given,
its Geant4 and Delphes widths and Delphes' own mean d0 error are overlaid. Writes
$DETOPT_RUNS/_difftracker/validation.json and validation.png. Pure Python + JAX: runs
on a login node in a few seconds.
"""
import json
import os
import re
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HERE))

import jax.numpy as jnp  # noqa: E402
from scipy.stats import norm  # noqa: E402

from detopt.design import Design  # noqa: E402
from difftracker import resolutions  # noqa: E402
from difftracker.idea_card import tracker_for_design  # noqa: E402

RUNS = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))


def gun_settings():
    """MOMENTA_GEV and THETA_DEG from fullsim/gun.py (without importing pyhepmc)."""
    text = (HERE / "fullsim" / "gun.py").read_text()
    grab = lambda name: tuple(float(x) for x in re.search(rf"{name} = \(([^)]*)\)", text).group(1).split(",") if x.strip())
    return grab("MOMENTA_GEV"), grab("THETA_DEG")


def designs():
    out = []
    for line in (HERE / "fullsim" / "designs.txt").read_text().splitlines():
        if line.strip() and not line.startswith("#"):
            name, r, x0, um = line.split()
            out.append((name, Design(float(r), float(x0), float(um))))
    return out


def mixture_width68(sigmas):
    """Half-width of the central 68.27 % of an equal-weight mixture of N(0, sigma_i)."""
    sigmas = np.asarray(sigmas)
    target = norm.cdf(1) - norm.cdf(-1)
    lo, hi = sigmas.min(), sigmas.max() * 1.01
    for _ in range(60):
        mid = 0.5 * (lo + hi)
        frac = np.mean(2 * norm.cdf(mid / sigmas) - 1)
        lo, hi = (mid, hi) if frac < target else (lo, mid)
    return 0.5 * (lo + hi)


def analytic(design, momenta, theta_range, drift_chamber_measures=True, n_theta=21):
    trk = tracker_for_design(design, drift_chamber_measures)
    thetas = np.radians(np.linspace(*theta_range, n_theta))
    rows = []
    for p in momenta:
        s = [float(resolutions(trk, p * np.sin(t), t)[0]) * 1e6 for t in thetas]
        rows.append({"p_gev": p, "sigma_d0_um": mixture_width68(s), "sigma_d0_um_theta90": float(
            resolutions(trk, p, jnp.pi / 2)[0]) * 1e6})
    return rows


def main(ref_path=None):
    momenta, theta_range = gun_settings()
    ref_path = Path(ref_path) if ref_path else RUNS / "_fullsim" / "d0_resolution.json"
    ref = json.loads(ref_path.read_text()) if ref_path.exists() else {}
    result = {}
    for name, d in designs():
        result[name] = {"design": d.to_dict(),
                        "analytic": analytic(d, momenta, theta_range),
                        "analytic_vtxwrap": analytic(d, momenta, theta_range, drift_chamber_measures=False)}
        if name in ref:
            for key in ("fullsim", "delphes", "fullsim_vtxwrap", "delphes_vtxwrap"):
                result[name][key] = ref[name].get(key)

    print(f"reference: {ref_path if ref else 'none found (analytic only)'}")
    for name, r in result.items():
        print(f"\n{name}  {r['design']}")
        # ana/d.err: against Delphes' own mean ErrorD0 (same quantity, no sampling noise);
        # ana/G4: against the Geant4 width (+- its bootstrap error). The full-card Geant4 fit
        # is not reliable at 1 GeV (drift-chamber hit association, fullsim/fit.py); use the
        # vertex + wrapper ("vtxwrap") columns there.
        has_ref = bool(r.get("delphes"))
        print(f"{'p':>6} {'analytic':>9}" + ("  delphes  d.err   G4 width   ana/d.err ana/G4 |  vtxwrap: analytic d.err  G4 width   ana/d.err ana/G4"
                                             if has_ref else ""))
        for i, a in enumerate(r["analytic"]):
            line = f"{a['p_gev']:6.1f} {a['sigma_d0_um']:9.2f}"
            if has_ref:
                dl, fs = r["delphes"][i], r["fullsim"][i]
                av, dv, fv = r["analytic_vtxwrap"][i], r["delphes_vtxwrap"][i], r["fullsim_vtxwrap"][i]
                line += (f"  {dl['sigma_d0_um']:7.2f}  {dl['mean_d0_err_um']:5.2f}  {fs['sigma_d0_um']:6.2f}±{fs['sigma_d0_um_err']:.2f}"
                         f"  {a['sigma_d0_um'] / dl['mean_d0_err_um']:6.3f} {a['sigma_d0_um'] / fs['sigma_d0_um']:6.3f}"
                         f" |  {av['sigma_d0_um']:16.2f} {dv['mean_d0_err_um']:5.2f}  {fv['sigma_d0_um']:6.2f}±{fv['sigma_d0_um_err']:.2f}"
                         f"  {av['sigma_d0_um'] / dv['mean_d0_err_um']:6.3f} {av['sigma_d0_um'] / fv['sigma_d0_um']:6.3f}")
            print(line)

    out = RUNS / "_difftracker"
    out.mkdir(parents=True, exist_ok=True)
    (out / "validation.json").write_text(json.dumps(result, indent=2))
    plot(result, out / "validation.png")
    print("\nwrote", out / "validation.json", "and validation.png")


def plot(result, path):
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt

    names = list(result)
    fig, axes = plt.subplots(1, len(names), figsize=(4.6 * len(names), 4.2), sharey=True)
    for ax, name in zip(np.atleast_1d(axes), names):
        r = result[name]
        p = [a["p_gev"] for a in r["analytic"]]
        ax.plot(p, [a["sigma_d0_um"] for a in r["analytic"]], "-", color="#1f6fb2", lw=2, label="Analytic (difftracker)")
        ax.plot(p, [a["sigma_d0_um"] for a in r["analytic_vtxwrap"]], "--", color="#1f6fb2", lw=1.2,
                label="Analytic, DCH as material")
        if r.get("delphes"):
            ax.plot(p, [x["sigma_d0_um"] for x in r["delphes"]], "s", color="#c4572a", label="Delphes (width)")
            ax.plot(p, [x["mean_d0_err_um"] for x in r["delphes"]], "x", color="#c4572a", label="Delphes (own error)")
        if r.get("fullsim"):
            # full card from 2 GeV only: the 1 GeV full-card fit is not reliable (see main)
            fs = [(pp, x) for pp, x in zip(p, r["fullsim"]) if pp >= 2]
            ax.errorbar([pp for pp, _ in fs], [x["sigma_d0_um"] for _, x in fs], yerr=[x["sigma_d0_um_err"] for _, x in fs],
                        fmt="o", color="#333333", ms=4, label="Geant4 (width)")
        if r.get("fullsim_vtxwrap"):
            ax.errorbar(p, [x["sigma_d0_um"] for x in r["fullsim_vtxwrap"]],
                        yerr=[x["sigma_d0_um_err"] for x in r["fullsim_vtxwrap"]],
                        fmt="o", mfc="none", color="#333333", ms=4, label="Geant4, DCH as material")
        d = r["design"]
        ax.set_title(f"{name}: {d['inner_radius_mm']:.1f} mm, {d['material_x0_percent']:.3f} % X$_0$, "
                     f"{d['hit_resolution_um']:.1f} $\\mu$m", fontsize=9)
        ax.set_xscale("log"); ax.set_yscale("log"); ax.set_xlabel("p [GeV]")
    np.atleast_1d(axes)[0].set_ylabel(r"$\sigma_{d_0}$ [$\mu$m]")
    np.atleast_1d(axes)[0].legend(fontsize=7)
    fig.tight_layout()
    fig.savefig(path, dpi=150)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else None)
