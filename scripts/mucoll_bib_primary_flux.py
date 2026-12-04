"""Flux of BIB_v9 primary particles through virtual barrel cylinders, for any radius.

The BIB primaries (MCParticles, all generatorStatus 1) start on the machine-detector interface:
the beam-pipe outer surface (r = 24 mm) and the nozzle. This propagates them without material:
photons and neutrons in straight lines, e+- on helices in a uniform 5 T field (up to N_TURNS turns,
no energy loss, no scattering), and counts crossings of a cylinder of radius R within the vertex
barrel length |z| < 65 mm, with and without the MAIA vertex time window (t - |x|/c smeared by
30 ps within [-0.09, 0.15] ns, after the overlay window [-0.18, 0.18] ns).

The crossing density per cm2 per bunch crossing, at the radii of the existing layers, is compared
with the SimHit density of mucoll_bib_hit_density.py, split by the type of the hit's primary.

    python3 scripts/mucoll_bib_primary_flux.py $SCRATCH/mucoll-bib-probe/BIB_v9
"""

from __future__ import annotations

import json
import os
import sys
from pathlib import Path

import numpy as np
import uproot

FILES_PER_BX_PER_BEAM = 1667
C = 299.792458  # mm/ns
B_T = 5.0
ZMAX = 65.0
RADII = [24.5, 25.0, 26.0, 27.0, 28.0, 29.0, 30.165, 32.215, 34.0, 37.0, 40.0, 51.165, 74.165, 102.165]
N_TURNS = 3
OV, DG, SIG_T = (-0.18, 0.18), (-0.09, 0.15), 0.03
OUT = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs")) / "mucoll_bib_hit_density"


def in_window(t, x, y, z, rng):
    dt = t - np.sqrt(x * x + y * y + z * z) / C
    dts = dt + rng.normal(0, SIG_T, len(dt))
    return (dt > OV[0]) & (dt < OV[1]) & (dts >= DG[0]) & (dts <= DG[1])


def straight(m, sel, rng):
    """Crossings of each radius by straight-line primaries: (all, in window) counts."""
    x0, y0, z0, t0 = (m[k][sel] for k in ("vx", "vy", "vz", "t"))
    p = np.sqrt(m["px"][sel] ** 2 + m["py"][sel] ** 2 + m["pz"][sel] ** 2)
    ux, uy, uz = (m[k][sel] / p for k in ("px", "py", "pz"))
    beta = p / np.sqrt(p ** 2 + m["mass"][sel] ** 2)
    a = ux ** 2 + uy ** 2
    b = 2 * (x0 * ux + y0 * uy)
    out = []
    for R in RADII:
        c = x0 ** 2 + y0 ** 2 - R ** 2
        disc = b * b - 4 * a * c
        n_all = n_win = 0
        for sgn in (-1, 1):
            with np.errstate(invalid="ignore", divide="ignore"):
                s = (-b + sgn * np.sqrt(disc)) / (2 * a)
            ok = (disc > 0) & (a > 0) & (s > 0)
            zc = z0 + s * uz
            ok &= np.abs(zc) < ZMAX
            if ok.any():
                xc, yc = x0[ok] + s[ok] * ux[ok], y0[ok] + s[ok] * uy[ok]
                tc = t0[ok] + s[ok] / (beta[ok] * C)
                n_all += int(ok.sum())
                n_win += int(in_window(tc, xc, yc, zc[ok], rng).sum())
        out.append((n_all, n_win))
    return out


def helix(m, sel, rng, nstep=720):
    """Crossings of each radius by e+- on helices (Bz = +5 T)."""
    x0, y0, z0, t0 = (m[k][sel] for k in ("vx", "vy", "vz", "t"))
    px, py, pz = (m[k][sel] for k in ("px", "py", "pz"))
    q = m["charge"][sel]
    pt = np.hypot(px, py)
    p = np.sqrt(pt ** 2 + pz ** 2)
    beta = p / np.sqrt(p ** 2 + 0.000511 ** 2)
    rc = pt / (0.299792458 * B_T) * 1000.0  # mm
    ux, uy = px / pt, py / pt
    cx, cy = x0 + np.sign(q) * rc * uy, y0 - np.sign(q) * rc * ux  # centre on the force side of v x B
    phi = np.linspace(0, 2 * np.pi * N_TURNS, nstep * N_TURNS)[None, :]
    a0 = np.arctan2(y0 - cy, x0 - cx)[:, None]
    ang = a0 - np.sign(q)[:, None] * phi
    X = cx[:, None] + rc[:, None] * np.cos(ang)
    Y = cy[:, None] + rc[:, None] * np.sin(ang)
    Z = z0[:, None] + (pz / pt * rc)[:, None] * phi
    r = np.hypot(X, Y)
    path = (rc * p / pt)[:, None] * phi
    T = t0[:, None] + path / (beta[:, None] * C)
    out = []
    for R in RADII:
        cross = np.diff(np.sign(r - R), axis=1) != 0
        cross &= np.abs(Z[:, 1:]) < ZMAX
        i, j = np.nonzero(cross)
        n_all = len(i)
        n_win = int(in_window(T[i, j + 1], X[i, j + 1], Y[i, j + 1], Z[i, j + 1], rng).sum()) if n_all else 0
        out.append((n_all, n_win))
    return out


def main():
    base = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(os.environ["SCRATCH"]) / "mucoll-bib-probe" / "BIB_v9"
    rng = np.random.default_rng(3)
    cols = {"vx": "vertex.x", "vy": "vertex.y", "vz": "vertex.z", "t": "time", "px": "momentum.x", "py": "momentum.y",
            "pz": "momentum.z", "mass": "mass", "charge": "charge", "pdg": "PDG"}
    tot = {k: np.zeros((len(RADII), 2)) for k in ("gamma", "e", "n")}
    nfiles = {}
    for beam in ("sim_mp", "sim_mm"):
        files = sorted(base.glob(f"{beam}/BIB_sim_*.edm4hep.root"))
        nfiles[beam] = len(files)
        for f in files:
            t = uproot.open(f)["events"]
            a = t.arrays([f"MCParticles.{v}" for v in cols.values()], library="np")
            m = {k: a[f"MCParticles.{v}"][0].astype(float) for k, v in cols.items()}
            apdg = np.abs(m["pdg"])
            scale = FILES_PER_BX_PER_BEAM / len(files)
            tot["gamma"] += scale * np.array(straight(m, apdg == 22, rng))
            tot["n"] += scale * np.array(straight(m, apdg == 2112, rng))
            tot["e"] += scale * np.array(helix(m, (apdg == 11) & (np.hypot(m["px"], m["py"]) > 0), rng))
        print(f"{beam}: {len(files)} files", flush=True)
    area = np.array([2 * np.pi * R * 2 * ZMAX / 100 for R in RADII])  # cm2 of the virtual cylinder
    res = {"radii_mm": RADII, "files": nfiles, "n_turns_e": N_TURNS,
           **{f"flux_{k}_{w}": (v[:, i] / area).tolist() for k, v in tot.items() for i, w in enumerate(("all", "maia"))}}
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / "primary_flux.json").write_text(json.dumps(res, indent=1))
    print(f"{'R mm':>7s} " + " ".join(f"{k + '_' + w:>11s}" for k in tot for w in ("all", "maia")) + "   [crossings / cm2 / BX, |z| < 65 mm]")
    for i, R in enumerate(RADII):
        print(f"{R:7.2f} " + " ".join(f"{tot[k][i, j] / area[i]:11.4g}" for k in tot for j in (0, 1)))


if __name__ == "__main__":
    main()
