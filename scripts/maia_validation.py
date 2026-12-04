#!/usr/bin/env python3
"""Validate the MAIA fast chain (cards/maia_template.tcl) against the MAIA paper.

    ./run.sh python scripts/maia_validation.py delphes     [--per-range 25]
    ./run.sh python scripts/maia_validation.py resolution  [--per-range 20000]

Reference: arXiv:2502.00181v1 (MAIA), Fig. 14a sigma(pT)/pT and Fig. 15a sigma(d0) vs
theta, single muons from the origin, no BIB (read from the vector figures by
scripts/maia_paper_points.py into refs/maia_2502.00181_figures/maia_v1_nobib_resolutions.json).

Samples (assumed to match the paper's muon guns, mucoll-benchmarks pgun_edm4hep.py, which
draws pT and theta uniformly): mu-, pT uniform in each of the paper's ranges (0-50,
50-250, 250-1000, 1000-5000 GeV; the lowest range starts at 1 GeV, the paper's track
cleaning cut), theta uniform in 10-170 degrees, phi uniform, from the origin.

delphes     Real Delphes (DelphesHepMC3) on a few events per range with the rendered
            baseline card; checks that each track's ErrorD0 and ErrorPT equal the standalone
            ObsTrk covariance for the same muon. Login-node sized (100 events by default).
resolution  Delphes' own track smearing (ObsTrk, the class TrackCovariance runs per track),
            with the geometry and field read from the rendered card by Delphes' card reader,
            on the full samples; Gaussian fits of reco - truth per theta bin, as in the paper.
            Writes resolution.json.

Outputs: $DETOPT_RUNS/_maia_validation/ (card.tcl, gun.hepmc3, delphes.root, *.json).
"""

from __future__ import annotations

import argparse
import json
import math
import os
import subprocess
import sys
from pathlib import Path

import numpy as np

REPO = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO))
from detopt.design import baseline, render_card  # noqa: E402

PAPER = REPO.parent / "refs" / "maia_2502.00181_figures" / "maia_v1_nobib_resolutions.json"
OUT = Path(os.environ.get("DETOPT_RUNS", REPO / "runs")) / "_maia_validation"
PT_RANGES = {"0-50": (1.0, 50.0), "50-250": (50.0, 250.0), "250-1000": (250.0, 1000.0),
             "1000-5000": (1000.0, 5000.0)}
THETA_EDGES = (15, 45, 75, 105, 135, 165)
THETA_GEN = (10.0, 170.0)
MUON_MASS = 0.1056583755
SEED = 20261202


def gun(n_per_range: int, seed: int) -> list[tuple[str, float, float, float]]:
    """(pT range, pT, theta, phi) for every muon, ranges in order."""
    rng = np.random.default_rng(seed)
    out = []
    for name, (lo, hi) in PT_RANGES.items():
        for _ in range(n_per_range):
            out.append((name, rng.uniform(lo, hi), math.radians(rng.uniform(*THETA_GEN)),
                        rng.uniform(0, 2 * math.pi)))
    return out


def load_delphes():
    import ROOT
    inc = Path(os.environ.get("DELPHES_DIR", "")) / "include"
    ROOT.gSystem.Load("libDelphes")
    ROOT.gInterpreter.AddIncludePath(str(inc))
    ROOT.gInterpreter.Declare('#include "TrackCovariance/SolGeom.h"\n'
                              '#include "TrackCovariance/ObsTrk.h"\n'
                              '#include "ExRootAnalysis/ExRootConfReader.h"\n')
    return ROOT


def geometry_from_card(ROOT, card: Path):
    """SolGeom and Bz exactly as Delphes' TrackCovariance module reads them from the card."""
    reader = ROOT.ExRootConfReader()
    reader.ReadFile(str(card))
    text = reader.GetParam("TrackSmearing::DetectorGeometry").GetString()
    bz = reader.GetParam("TrackSmearing::Bz").GetDouble()
    geo = ROOT.SolGeom()
    geo.Read(text)
    geo.SetBz(bz)
    return geo, bz, text


def obs_track(ROOT, geo, pt, theta, phi, charge=-1.0):
    p = ROOT.TVector3(pt * math.cos(phi), pt * math.sin(phi), pt / math.tan(theta))
    return ROOT.ObsTrk(ROOT.TVector3(0, 0, 0), p, charge, MUON_MASS, geo)


def rendered_card() -> Path:
    OUT.mkdir(parents=True, exist_ok=True)
    return render_card(baseline("muon-collider"), None, OUT / "card.tcl")


# --------------------------------------------------------------------------- delphes
def run_delphes(n_per_range: int) -> None:
    import pyhepmc
    import uproot

    card = rendered_card()
    muons = gun(n_per_range, SEED + 1)
    hepmc = OUT / "gun.hepmc3"
    with pyhepmc.open(str(hepmc), "w", format="HepMC3") as f:
        for i, (_, pt, th, ph) in enumerate(muons):
            px, py, pz = pt * math.cos(ph), pt * math.sin(ph), pt / math.tan(th)
            e = math.sqrt(px * px + py * py + pz * pz + MUON_MASS ** 2)
            ev = pyhepmc.GenEvent(pyhepmc.Units.GEV, pyhepmc.Units.MM)
            ev.event_number = i
            beam = pyhepmc.GenParticle((0, 0, e, e), 13, 4)
            mu = pyhepmc.GenParticle((px, py, pz, e), 13, 1)
            mu.generated_mass = MUON_MASS
            v = pyhepmc.GenVertex((0, 0, 0, 0))
            v.add_particle_in(beam)
            v.add_particle_out(mu)
            ev.add_vertex(v)
            f.write(ev)
    root = OUT / "delphes.root"
    root.unlink(missing_ok=True)
    log = OUT / "delphes.log"
    with open(log, "w") as lf:
        subprocess.run(["DelphesHepMC3", str(card), str(root), str(hepmc)], check=True,
                       stdout=lf, stderr=subprocess.STDOUT)

    tree = uproot.open(root)["Delphes"]
    a = tree.arrays(["Track.PT", "Track.D0", "Track.ErrorD0", "Track.ErrorPT", "Track.PID"], library="np")
    ROOT = load_delphes()
    geo, bz, _ = geometry_from_card(ROOT, card)
    rows, missing = [], 0
    for i, (rng_name, pt, th, ph) in enumerate(muons):
        pts = a["Track.PT"][i]
        if len(pts) != 1:
            missing += 1
            continue
        trk = obs_track(ROOT, geo, pt, th, ph)
        cov = trk.GetCov()
        sd0 = math.sqrt(cov(0, 0)) * 1e3  # mm
        # TrackCovariance.cc converts sigma(C) to sigma(pT) with the smeared pT of the track.
        pt_obs = float(pts[0])
        spt = 2 * math.sqrt(cov(2, 2)) * pt_obs * pt_obs / (0.2998 * bz)
        rows.append({"range": rng_name, "pt": pt, "theta_deg": math.degrees(th),
                     "delphes_error_d0_mm": float(a["Track.ErrorD0"][i][0]), "obstrk_sigma_d0_mm": sd0,
                     "delphes_error_pt": float(a["Track.ErrorPT"][i][0]), "obstrk_sigma_pt": spt,
                     "delphes_pt": float(pts[0]), "delphes_d0_mm": float(a["Track.D0"][i][0])})
    rel_d0 = max(abs(r["delphes_error_d0_mm"] / r["obstrk_sigma_d0_mm"] - 1) for r in rows)
    rel_pt = max(abs(r["delphes_error_pt"] / r["obstrk_sigma_pt"] - 1) for r in rows)
    summary = {"events": len(muons), "tracks": len(rows), "events_without_one_track": missing,
               "max_rel_diff_error_d0": rel_d0, "max_rel_diff_error_pt": rel_pt, "bz": bz,
               "card": str(card), "tracks_detail": rows}
    (OUT / "delphes_check.json").write_text(json.dumps(summary, indent=1))
    print(f"Delphes: {len(muons)} events, {len(rows)} with one track, {missing} without")
    print(f"max |ErrorD0 / ObsTrk sigma(d0) - 1| = {rel_d0:.2e},  "
          f"max |ErrorPT / ObsTrk sigma(pT) - 1| = {rel_pt:.2e}  (Bz = {bz} T)")
    print("wrote", OUT / "delphes_check.json")


# --------------------------------------------------------------------------- resolution
def gauss_sigma(ROOT, x: np.ndarray, nsig: float = 2.0) -> tuple[float, float]:
    """Gaussian width of the core: fit in +-nsig sigma around the mean, iterated.

    The paper says only "a Gaussian fit to residuals"; its fit range is not given. Each
    sample spans a factor 5 or more in pT, so the residuals are a mixture of Gaussians and
    the fitted width depends on the range: resolution() also reports +-1.5 and +-3 sigma
    fits and IQR / 1.349 as the spread from this choice.
    """
    mean = float(np.median(x))
    sigma = float(np.subtract(*np.percentile(x, [75, 25]))) / 1.349
    for _ in range(4):
        h = ROOT.TH1D("h", "", 100, mean - 4 * sigma, mean + 4 * sigma)
        h.SetDirectory(0)
        h.FillN(len(x), np.asarray(x, dtype=float), np.ones(len(x)))
        f = ROOT.TF1("g", "gaus", mean - nsig * sigma, mean + nsig * sigma)
        f.SetParameters(h.GetMaximum(), mean, sigma)
        h.Fit(f, "QNR")
        mean, sigma, err = f.GetParameter(1), abs(f.GetParameter(2)), f.GetParError(2)
    return sigma, err


def width_variants(ROOT, x: np.ndarray) -> dict[str, float]:
    return {"fit_1p5sigma": gauss_sigma(ROOT, x, 1.5)[0], "fit_3sigma": gauss_sigma(ROOT, x, 3.0)[0],
            "iqr": float(np.subtract(*np.percentile(x, [75, 25]))) / 1.349}


def run_resolution(n_per_range: int) -> None:
    ROOT = load_delphes()
    ROOT.gRandom.SetSeed(SEED)
    card = rendered_card()
    geo, bz, _ = geometry_from_card(ROOT, card)
    paper = json.loads(PAPER.read_text())
    muons = gun(n_per_range, SEED)
    rec = {name: {"theta": [], "d0": [], "ptrel": [], "sd0": [], "spt": []} for name in PT_RANGES}
    rejected = {name: 0 for name in PT_RANGES}
    for name, pt, th, ph in muons:
        trk = obs_track(ROOT, geo, pt, th, ph)
        if trk.GetUmeas() < 6:  # TrackCovariance's MinMeasure
            rejected[name] += 1
            continue
        par = trk.GetObsPar()
        pt_obs = trk.GetObsP().Pt()
        cov = trk.GetCov()
        r = rec[name]
        r["theta"].append(math.degrees(th))
        r["d0"].append(par[0] * 1e3)  # mm; generated d0 = 0
        r["ptrel"].append(pt_obs / pt - 1)
        r["sd0"].append(math.sqrt(cov(0, 0)) * 1e3)
        r["spt"].append(2 * math.sqrt(cov(2, 2)) * pt / (0.2998 * bz))
    result = {"card": str(card), "bz": bz, "per_range": n_per_range, "seed": SEED,
              "theta_edges_deg": THETA_EDGES, "rejected_below_6_measurements": rejected,
              "paper": paper["source"], "ranges": {}}
    for name, r in rec.items():
        th = np.array(r["theta"])
        rows = []
        for k in range(len(THETA_EDGES) - 1):
            sel = (th >= THETA_EDGES[k]) & (th < THETA_EDGES[k + 1])
            d0 = np.array(r["d0"])[sel]
            ptrel = np.array(r["ptrel"])[sel]
            s_d0, e_d0 = gauss_sigma(ROOT, d0)
            s_pt, e_pt = gauss_sigma(ROOT, ptrel)
            v_d0 = {k: 1e3 * v for k, v in width_variants(ROOT, d0).items()}
            v_pt = width_variants(ROOT, ptrel)
            p_d0 = paper["d0_mm"][name][k]["value"]
            p_pt = paper["pt_rel"][name][k]["value"]
            rows.append({
                "theta_bin_deg": [THETA_EDGES[k], THETA_EDGES[k + 1]], "tracks": int(sel.sum()),
                "sigma_d0_um": 1e3 * s_d0, "sigma_d0_um_err": 1e3 * e_d0,
                "median_track_sigma_d0_um": 1e3 * float(np.median(np.array(r["sd0"])[sel])),
                "sigma_d0_um_variants": v_d0, "sigma_pt_rel_variants": v_pt,
                "paper_sigma_d0_um": 1e3 * p_d0, "ratio_d0": s_d0 / p_d0,
                "sigma_pt_rel": s_pt, "sigma_pt_rel_err": e_pt,
                "median_track_sigma_pt_rel": float(np.median(np.array(r["spt"])[sel])),
                "paper_sigma_pt_rel": p_pt, "ratio_pt": s_pt / p_pt,
            })
        result["ranges"][name] = rows
    (OUT / "resolution.json").write_text(json.dumps(result, indent=1))
    print(f"Bz = {bz} T; tracks with < 6 measurements (rejected): {rejected}")
    print(f"{'pT range':>10} {'theta':>9} | {'d0 Delphes':>10} {'paper':>6} {'ratio':>6} | "
          f"{'pT/pT Delphes':>13} {'paper':>8} {'ratio':>6}")
    for name, rows in result["ranges"].items():
        for row in rows:
            lo, hi = row["theta_bin_deg"]
            print(f"{name:>10} {lo:3d}-{hi:3d}   | {row['sigma_d0_um']:8.2f}um {row['paper_sigma_d0_um']:6.2f} "
                  f"{row['ratio_d0']:6.2f} | {row['sigma_pt_rel']:13.5f} {row['paper_sigma_pt_rel']:8.5f} "
                  f"{row['ratio_pt']:6.2f}")
    print("wrote", OUT / "resolution.json")


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("mode", choices=("delphes", "resolution"))
    ap.add_argument("--per-range", type=int)
    a = ap.parse_args()
    if a.mode == "delphes":
        run_delphes(a.per_range or 25)
    else:
        run_resolution(a.per_range or 20000)


if __name__ == "__main__":
    main()
