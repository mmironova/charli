#!/usr/bin/env python3
"""Delphes' own track-parameter errors on a (particle, p, theta) grid, as a reference for
difftracker.

    ./run.sh python scripts/delphes_error_grid.py [DESIGN_NAME ...]

One particle per grid point (TrackCovariance's errors are a function of the particle's
momentum, polar angle and mass only, so no sampling is needed): mu- and pi+ at
MOMENTA_GEV x THETA_DEG, from the origin, phi = 0. For each design of fullsim/designs.txt
named on the command line (default: baseline and bad; also vtx5_test, a five-layer design
with every vertex barrel layer moved, see VTX5_TEST), the card is rendered from
cards/idea_template.tcl, Delphes (DelphesHepMC3, the pinned Key4hep release) runs on the
sample, and the errors of the one reconstructed track per event are written, in Delphes'
units (mm, rad, GeV), to $DETOPT_RUNS/_difftracker/delphes_errors.json (other design
lists: delphes_errors_<names>.json).

A few hundred single-particle events: seconds of CPU, fine on a login node.
"""
import json
import os
import subprocess
import sys
import tempfile
from pathlib import Path

import numpy as np
import pyhepmc
import uproot

HERE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HERE))
from detopt.design import Design, render_card  # noqa: E402

RUNS = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))
MOMENTA_GEV = (0.5, 1.0, 2.0, 5.0, 10.0, 20.0, 50.0)
THETA_DEG = (10.0, 12.0, 15.0, 20.0, 25.0, 30.0, 35.0, 40.0, 50.0, 60.0, 70.0, 80.0, 90.0)
PARTICLES = {13: 0.1056583755, 211: 0.13957039}  # PDG id: mass [GeV]
ERRORS = ("ErrorD0", "ErrorDZ", "ErrorPhi", "ErrorC", "ErrorCtgTheta", "ErrorPT", "ErrorP",
          "ErrorD0Phi", "ErrorD0C", "ErrorD0DZ", "ErrorD0CtgTheta", "ErrorPhiC", "ErrorPhiDZ",
          "ErrorPhiCtgTheta", "ErrorCDZ", "ErrorCCtgTheta", "ErrorDZCtgTheta")


def grid():
    return [(pid, p, th) for pid in PARTICLES for p in MOMENTA_GEV for th in THETA_DEG]


def write_hepmc(path: Path, points) -> None:
    with pyhepmc.open(str(path), "w", format="HepMC3") as f:
        for n, (pid, p, th) in enumerate(points):
            m = PARTICLES[pid]
            t = np.radians(th)
            e = np.hypot(p, m)
            ev = pyhepmc.GenEvent(pyhepmc.Units.GEV, pyhepmc.Units.MM)
            ev.event_number = n
            beam = pyhepmc.GenParticle((0, 0, e, e), 11, 4)
            part = pyhepmc.GenParticle((p * np.sin(t), 0.0, p * np.cos(t), e), pid, 1)
            part.generated_mass = m
            v = pyhepmc.GenVertex((0, 0, 0, 0))
            v.add_particle_in(beam)
            v.add_particle_out(part)
            ev.add_vertex(v)
            f.write(ev)


# Five-layer check of detopt.design.card_text: every vertex barrel layer changed.
VTX5_TEST = Design.from_layers((13.7, 20.0, 30.0, 120.0, 300.0), (0.075, 0.1, 0.2, 0.5, 0.6),
                               (2.5, 3.0, 4.0, 5.0, 10.0))
DEFAULT_NAMES = ["baseline", "bad"]


def designs(names):
    out = {"vtx5_test": VTX5_TEST} if "vtx5_test" in names else {}
    for line in (HERE / "fullsim" / "designs.txt").read_text().splitlines():
        if line.strip() and not line.startswith("#"):
            name, r, x0, um = line.split()
            if name in names:
                out[name] = Design(float(r), float(x0), float(um))
    return out


def main(names):
    points = grid()
    result = {"grid": {"particles": list(PARTICLES), "momenta_gev": MOMENTA_GEV, "theta_deg": THETA_DEG},
              "units": "Delphes Track branch: mm, rad, GeV; ErrorC in 1/mm (C = half curvature)",
              "designs": {}}
    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        write_hepmc(tmp / "grid.hepmc3", points)
        for name, d in designs(names).items():
            card = render_card(d, HERE / "cards" / "idea_template.tcl", tmp / f"{name}.tcl")
            out = tmp / f"{name}.root"
            log = subprocess.run(["DelphesHepMC3", str(card), str(out), str(tmp / "grid.hepmc3")],
                                 capture_output=True, text=True)
            if log.returncode != 0:
                sys.exit(f"Delphes failed for {name}:\n{log.stdout[-2000:]}\n{log.stderr[-2000:]}")
            t = uproot.open(out)["Delphes"]
            a = t.arrays([f"Track.{k}" for k in ERRORS + ("PT", "CtgTheta", "D0", "DZ")], library="np")
            rows = []
            for n, (pid, p, th) in enumerate(points):
                if len(a["Track.ErrorD0"][n]) != 1:
                    rows.append({"pid": pid, "p_gev": p, "theta_deg": th, "n_tracks": int(len(a["Track.ErrorD0"][n]))})
                    continue
                row = {"pid": pid, "p_gev": p, "theta_deg": th, "n_tracks": 1}
                row.update({k: float(a[f"Track.{k}"][n][0]) for k in ERRORS + ("PT", "CtgTheta")})
                rows.append(row)
            result["designs"][name] = {"design": d.to_dict(), "tracks": rows}
            missing = sum(r["n_tracks"] != 1 for r in rows)
            print(f"{name}: {len(rows)} grid points, {missing} without exactly one track")
    dest = RUNS / "_difftracker"
    dest.mkdir(parents=True, exist_ok=True)
    path = dest / ("delphes_errors.json" if names == DEFAULT_NAMES else f"delphes_errors_{'_'.join(names)}.json")
    path.write_text(json.dumps(result, indent=1))
    print("wrote", path)


if __name__ == "__main__":
    main(sys.argv[1:] or DEFAULT_NAMES)
