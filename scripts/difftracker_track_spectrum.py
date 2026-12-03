#!/usr/bin/env python3
"""Momentum and polar-angle spectrum of the tracks in Z(nunu)H(cc) events, for the
physics-weighted difftracker objective.

    python scripts/difftracker_track_spectrum.py [N_EVENTS]

Reads the shared generator-level events of wzp6_ee_nunuH_Hcc_ecm240 ($DETOPT_GEN, made
once by detopt/generate.py; never regenerated here), odd-numbered events only (even ones
are tagger training events). Tracks: stable charged particles inside the IDEA card's
tracking acceptance (pT > 0.1 GeV, |eta| < 2.56), produced within 10 mm of the beam line
(prompt and heavy-flavour decay products; not K0S / Lambda daughters, conversions).
"c tracks": those with a charm hadron among their ancestors, whose impact parameters
carry the c-tagging information.

Writes $DETOPT_RUNS/_difftracker/track_spectrum.json: every selected track (p, theta,
pdg id, mass, from_charm) and a fixed random subsample of each set (seed 1) that the
objective uses, so it is reproducible. Pure Python (uproot); about a minute on one core
for the default 2000 events.
"""
import json
import os
import sys
from pathlib import Path

import numpy as np
import uproot

GEN = Path(os.environ.get("DETOPT_GEN", Path(os.environ.get("SCRATCH", ".")) / "detopt-gen"))
RUNS = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))
SAMPLE = "wzp6_ee_nunuH_Hcc_ecm240"
N_SUBSAMPLE = 512
BRANCHES = ["PID", "Status", "M1", "Charge", "Mass", "Px", "Py", "Pz", "PT", "Eta", "X", "Y"]


def is_charm_hadron(pid):
    a = np.abs(pid)
    return ((a // 100) % 10 == 4) | ((a // 1000) % 10 == 4)


def from_charm(i, pid, m1, cache):
    """True if particle i has a charm hadron among its ancestors (first-mother chain)."""
    path = []
    while i >= 0 and i not in cache:
        path.append(i)
        if is_charm_hadron(pid[i]):
            break
        i = m1[i]
    val = cache.get(i, bool(i >= 0 and is_charm_hadron(pid[i])))
    for j in path:
        cache[j] = val
    return val


def main(n_events=2000):
    manifest = json.loads((GEN / SAMPLE / "manifest.json").read_text())
    tracks = []
    seen = 0
    for chunk in manifest["inputs"]:
        a = uproot.open(GEN / SAMPLE / chunk["file"])["Delphes"].arrays(
            [f"Particle.{b}" for b in BRANCHES], library="np")
        for ev in range(len(a["Particle.PID"])):
            index = chunk["first_event"] + ev
            if index % 2 == 0:
                continue
            seen += 1
            pid, st, m1 = a["Particle.PID"][ev], a["Particle.Status"][ev], a["Particle.M1"][ev]
            q, pt, eta = a["Particle.Charge"][ev], a["Particle.PT"][ev], a["Particle.Eta"][ev]
            r_prod = np.hypot(a["Particle.X"][ev], a["Particle.Y"][ev])
            sel = (st == 1) & (np.abs(q) == 1) & (pt > 0.1) & (np.abs(eta) < 2.56) & (r_prod < 10.0)
            cache = {}
            for i in np.where(sel)[0]:
                px, py, pz = a["Particle.Px"][ev][i], a["Particle.Py"][ev][i], a["Particle.Pz"][ev][i]
                p = float(np.sqrt(px * px + py * py + pz * pz))
                tracks.append({"p_gev": p, "theta": float(np.arctan2(np.hypot(px, py), pz)),
                               "pid": int(pid[i]), "mass_gev": float(a["Particle.Mass"][ev][i]),
                               "from_charm": bool(from_charm(int(i), pid, m1, cache))})
            if seen >= n_events:
                break
        if seen >= n_events:
            break

    rng = np.random.default_rng(1)
    all_idx = np.arange(len(tracks))
    c_idx = np.array([i for i, t in enumerate(tracks) if t["from_charm"]])
    sub = {"all": sorted(rng.choice(all_idx, N_SUBSAMPLE, replace=False).tolist()),
           "charm": sorted(rng.choice(c_idx, N_SUBSAMPLE, replace=False).tolist())}
    out = {"sample": SAMPLE, "events": seen, "event_parity": "odd",
           "selection": "status 1, |q| = 1, pT > 0.1 GeV, |eta| < 2.56, production radius < 10 mm",
           "tracks": tracks, "subsample": sub}
    dest = RUNS / "_difftracker"
    dest.mkdir(parents=True, exist_ok=True)
    (dest / "track_spectrum.json").write_text(json.dumps(out))
    p = np.array([t["p_gev"] for t in tracks]); c = np.array([t["from_charm"] for t in tracks])
    print(f"{seen} events, {len(tracks)} tracks ({c.sum()} from charm); "
          f"median p all {np.median(p):.2f} GeV, charm {np.median(p[c]):.2f} GeV; "
          f"p < 2 GeV: all {np.mean(p < 2):.2f}, charm {np.mean(p[c] < 2):.2f}")
    print("wrote", dest / "track_spectrum.json")


if __name__ == "__main__":
    main(*(int(x) for x in sys.argv[1:]))
