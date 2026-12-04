"""Beam-induced-background SimHit density in the MAIA vertex detector and inner tracker.

No reconstruction: reads the Geant4 SimTrackerHits of the public BIB_v9 sample (MAIA_v0,
10 TeV, one file = one pseudo-event = 1/1667 of one beam's bunch crossing), counts hits per
layer and divides by the sensitive area of that layer taken from the k4geo MAIA_v0 XML.

Three selections, all following the MAIAConfig steering (mucoll-benchmarks v3.2):
  all      every SimHit
  overlay  OverlayTiming integration window on t - |x|/c (raw sim time):
           VXD [-0.18, 0.18] ns, IT [-0.36, 0.36] ns
  maia     overlay window, then DDPlanarDigi: time smeared by 30 ps (VXD) / 60 ps (IT) and
           kept if t_smeared - |x|/c is in VXD [-0.09, 0.15] ns, IT [-0.18, 0.30] ns
           (CorrectTimeWindowForPropagation = True)

Scaling: density per bunch crossing = sum over beams of 1667 * <hits per file> / area.
Statistical error: bootstrap over files, independently per beam.

    python3 scripts/mucoll_bib_hit_density.py $SCRATCH/mucoll-bib-probe/BIB_v9
"""

from __future__ import annotations

import json
import math
import os
import re
import sys
from pathlib import Path

import numpy as np
import uproot

FILES_PER_BX_PER_BEAM = 1667  # MAIAConfig digi_args.py default ("EU24 BIB"); decided 2026-12-02
C_MM_PER_NS = 299.792458
GEO = Path("/global/cfs/cdirs/atlas/mironova/detector_opt/mucoll/k4geo/MuColl/MAIA/compact/MAIA_v0")
OUT = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs")) / "mucoll_bib_hit_density"

COLLS = {  # collection: (overlay window, digi window, time resolution) in ns
    "VertexBarrelCollection": ((-0.18, 0.18), (-0.09, 0.15), 0.03),
    "VertexEndcapCollection": ((-0.18, 0.18), (-0.09, 0.15), 0.03),
    "InnerTrackerBarrelCollection": ((-0.36, 0.36), (-0.18, 0.30), 0.06),
    "InnerTrackerEndcapCollection": ((-0.36, 0.36), (-0.18, 0.30), 0.06),
}
SELS = ("all", "overlay", "maia")


# ---------------------------------------------------------------- geometry (k4geo MAIA_v0)
def _consts():
    """Numeric constants of the vertex and inner tracker XML (mm)."""
    txt = "".join((GEO / f).read_text() for f in ("MAIA_v0.xml", "Vertex_o2_v06_01.xml", "InnerTracker_o2_v07_01.xml"))
    raw = dict(re.findall(r'<constant name="(\w+)"\s+(?:type="\w+"\s+)?value="([^"]+)"', txt))
    env = {"mm": 1.0, "cm": 10.0, "m": 1000.0, "pi": math.pi, "deg": math.pi / 180, "tan": math.tan, "sin": math.sin}
    vals = {}
    for _ in range(10):  # resolve forward references
        for k, v in raw.items():
            if k in vals:
                continue
            try:
                vals[k] = float(eval(v.replace("(int)", ""), {"__builtins__": {}}, {**env, **vals}))
            except Exception:
                pass
    return vals


def layer_geometry():
    """{(collection, layer): dict(r_mm, z_mm, area_cm2 per side for endcaps)} from the XML."""
    k = _consts()
    g = {}
    # vertex barrel (ZSegmentedPlanarTracker): sensor plane at ladder distance + support, width x 2*zmax
    sup, sen, gap = k["VertexBarrel_Support_Thickness"], k["VertexBarrel_Sensitive_Thickness"], k["VertexBarrel_DoubleLayer_Gap"]
    for lid, i, extra in ((0, 1, sup), (1, 1, sup + sen + gap), (2, 2, sup), (4, 3, sup), (6, 4, sup)):
        r = k[f"VertexBarrel_r{i}"] + extra + sen / 2
        area = k[f"VertexBarrel_Layer{i}_Staves"] * k[f"VertexBarrel_Layer{i}_width"] * 2 * k["VertexBarrel_zmax"]
        g[("VertexBarrelCollection", lid)] = dict(r_mm=r, area_cm2=area / 100)
    # vertex endcap: 16 trapezoids from rmin_i to rmax, double layers (ids 2i, 2i+1)
    n = k["VertexEndcapModules"]
    for i in range(4):
        rmin, rmax = k[f"VertexEndcap_rmin{i + 1}"], k["VertexEndcap_rmax"]
        area = n * math.tan(math.pi / n) * (rmax ** 2 - rmin ** 2)
        for lid in (2 * i, 2 * i + 1):
            g[("VertexEndcapCollection", lid)] = dict(rmin_mm=rmin, rmax_mm=rmax, z_mm=k[f"VertexEndcap_z{i + 1}"], area_cm2=area / 100)
    # inner tracker barrel: nphi x nz modules of 30.1 x 30.1 mm (module envelope = sensor)
    txt = (GEO / "InnerTracker_o2_v07_01.xml").read_text()
    for lid, nphi, nz in ((0, 28, 32), (1, 76, 32), (2, 124, 46)):
        assert f'nphi="{nphi // 2}*2"' in txt and f'nz="{nz}"' in txt
        g[("InnerTrackerBarrelCollection", lid)] = dict(r_mm=k[f"InnerTracker_Barrel_radius_{lid}"], area_cm2=nphi * nz * 30.1 ** 2 / 100)
    # inner tracker endcap: rings of 26 modules of (N x M) * ITM^2
    itm = k["ITM"]
    ec = txt[txt.index('name="InnerTrackerEndcap"'):]
    for lid, body in re.findall(r'<layer id="(\d)">(.*?)</layer>', ec, re.S):
        rings = re.findall(r'nmodules="(\d+)".*?module="InnerTrackerEndcapModule_(\d+)x(\d+)_', body)
        area = sum(int(nm) * int(a) * int(b) * itm ** 2 for nm, a, b in rings)
        g[("InnerTrackerEndcapCollection", int(lid))] = dict(rmin_mm=k[f"InnerTracker_Endcap_radius_{lid}"], z_mm=k[f"InnerTracker_Endcap_z_{lid}"],
                                                              area_cm2=area / 100)
    return g


# ---------------------------------------------------------------- hits
def read_file(path: Path, rng):
    """Per (collection, layer, side): hit counts for each selection, plus parent-type counts."""
    t = uproot.open(path)["events"]
    pdg_all = t["MCParticles.PDG"].array(library="np")[0]
    res = {}
    for c, (ov, dg, sig_t) in COLLS.items():
        a = t.arrays([f"{c}.cellID", f"{c}.time", f"{c}.position.x", f"{c}.position.y", f"{c}.position.z",
                      f"_{c}_particle/_{c}_particle.index"], library="np")
        cid = a[f"{c}.cellID"][0].astype(np.uint64)
        lay = ((cid >> np.uint64(7)) & np.uint64(63)).astype(int)
        side = ((cid >> np.uint64(5)) & np.uint64(3)).astype(int)
        side[side > 1] -= 4
        x, y, z = (a[f"{c}.position.{q}"][0] for q in "xyz")
        dt = a[f"{c}.time"][0] - np.sqrt(x * x + y * y + z * z) / C_MM_PER_NS
        in_ov = (dt > ov[0]) & (dt < ov[1])
        dts = dt + rng.normal(0, sig_t, len(dt))
        in_maia = in_ov & (dts >= dg[0]) & (dts <= dg[1])
        parent = np.abs(pdg_all[a[f"_{c}_particle/_{c}_particle.index"][0]])
        ptype = np.select([parent == 11, parent == 22, parent == 2112], [0, 1, 2], 3)  # e, gamma, n, other
        for key in set(zip(lay.tolist(), side.tolist())):
            s = (lay == key[0]) & (side == key[1])
            res[(c, *key)] = dict(all=int(s.sum()), overlay=int((s & in_ov).sum()), maia=int((s & in_maia).sum()),
                                  parent_all=np.bincount(ptype[s], minlength=4).tolist(),
                                  parent_maia=np.bincount(ptype[s & in_maia], minlength=4).tolist(),
                                  parents_maia=int(len(np.unique(a[f"_{c}_particle/_{c}_particle.index"][0][s & in_maia]))))
    return res


def main():
    base = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(os.environ["SCRATCH"]) / "mucoll-bib-probe" / "BIB_v9"
    geo = layer_geometry()
    rng = np.random.default_rng(1)
    per_beam = {}
    for beam in ("sim_mp", "sim_mm"):
        files = sorted(base.glob(f"{beam}/BIB_sim_*.edm4hep.root"))
        per_beam[beam] = [read_file(f, rng) for f in files]
        print(f"{beam}: {len(files)} files", flush=True)
    keys = sorted({(c, l) for b in per_beam.values() for r in b for (c, l, s) in r})
    nboot = 2000
    brng = np.random.default_rng(2)
    rows = []
    for c, l in keys:
        gk = geo[(c, l)]
        nside = 2 if "Endcap" in c else 1
        area = gk["area_cm2"] * nside  # both endcaps together
        row = dict(collection=c, layer=l, area_cm2=area, **{k: v for k, v in gk.items() if k != "area_cm2"})
        for sel in SELS:
            dens, boots = 0.0, np.zeros(nboot)
            for beam, recs in per_beam.items():
                n = np.array([sum(r.get((c, l, s), {}).get(sel, 0) for s in (-1, 0, 1)) for r in recs], float)
                scale = FILES_PER_BX_PER_BEAM / area
                dens += scale * n.mean()
                boots += scale * n[brng.integers(0, len(n), (nboot, len(n)))].mean(axis=1)
                row[f"files_{beam}"] = len(n)
                row[f"hits_{sel}_{beam}"] = int(n.sum())
            row[f"density_{sel}"] = dens
            row[f"density_{sel}_err"] = float(boots.std())
        par = np.zeros(4); parm = np.zeros(4); npar = 0
        for recs in per_beam.values():
            for r in recs:
                for s in (-1, 0, 1):
                    if (c, l, s) in r:
                        par += r[(c, l, s)]["parent_all"]; parm += r[(c, l, s)]["parent_maia"]; npar += r[(c, l, s)]["parents_maia"]
        row["parent_frac_all"] = dict(zip(("e", "gamma", "n", "other"), (par / max(par.sum(), 1)).round(3).tolist()))
        row["parent_frac_maia"] = dict(zip(("e", "gamma", "n", "other"), (parm / max(parm.sum(), 1)).round(3).tolist()))
        row["distinct_parents_maia"] = npar
        rows.append(row)

    fits = {}
    for name, sel_c in (("vxd_barrel", ("VertexBarrelCollection",)), ("it_barrel", ("InnerTrackerBarrelCollection",)),
                        ("all_barrel", ("VertexBarrelCollection", "InnerTrackerBarrelCollection"))):
        for sel in SELS:
            pts = [(r["r_mm"], r[f"density_{sel}"], r[f"density_{sel}_err"]) for r in rows if r["collection"] in sel_c and r[f"density_{sel}"] > 0]
            R, D, E = map(np.array, zip(*pts))
            X, Y, W = np.log(R / 30.0), np.log(D), (D / E) ** 2
            A = np.vstack([np.ones_like(X), X]).T
            cov = np.linalg.inv(A.T @ (A * W[:, None]))
            p = cov @ (A.T @ (W * Y))
            chi2 = float(np.sum(W * (Y - A @ p) ** 2))
            fits[f"{name}_{sel}"] = dict(D30=float(np.exp(p[0])), D30_err=float(np.exp(p[0]) * math.sqrt(cov[0, 0])),
                                         n=float(-p[1]), n_err=float(math.sqrt(cov[1, 1])), chi2=chi2, ndf=len(R) - 2)
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / "hit_density.json").write_text(json.dumps(dict(
        files_per_bx_per_beam=FILES_PER_BX_PER_BEAM, sample=str(base), selections=__doc__.split("Scaling")[0].split("all, overlay")[0],
        layers=rows, fits_power_law_D30_times_R_over_30mm_to_minus_n=fits), indent=1))
    print(f"{'coll':28s} {'L':>2s} {'r/z [mm]':>9s} {'area cm2':>9s} {'all /cm2/BX':>16s} {'overlay':>14s} {'MAIA window':>14s}  parents(maia)  e/g/n frac (maia)")
    for r in rows:
        pos = f"r={r['r_mm']:.1f}" if "r_mm" in r else f"z={r['z_mm']:.0f}"
        f = r["parent_frac_maia"]
        print(f"{r['collection'][:-10]:28s} {r['layer']:2d} {pos:>9s} {r['area_cm2']:9.0f} "
              + " ".join(f"{r[f'density_{s}']:8.3g}+-{r[f'density_{s}_err']:<6.2g}" for s in SELS)
              + f"  {r['distinct_parents_maia']:6d}   {f['e']:.2f}/{f['gamma']:.2f}/{f['n']:.2f}")
    for k, f in fits.items():
        print(f"fit {k:22s} D(30mm) = {f['D30']:8.3g} +- {f['D30_err']:.2g} /cm2/BX, n = {f['n']:.2f} +- {f['n_err']:.2f}, chi2/ndf = {f['chi2']:.1f}/{f['ndf']}")


if __name__ == "__main__":
    main()
