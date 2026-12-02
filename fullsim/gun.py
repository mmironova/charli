#!/usr/bin/env python3
"""Single-muon sample (HepMC3) read by both Geant4 (ddsim) and Delphes, so the two
simulations see the same particles.

    ./run.sh python fullsim/gun.py OUT.hepmc3 [N_PER_MOMENTUM] [SEED]

mu- from the origin, momenta MOMENTA_GEV (N_PER_MOMENTUM each, default 1000), theta
uniform in 80-100 degrees (inside layer 1 for every design: half-length 96.5 mm), phi
uniform. Each event has a dummy incoming beam particle (status 4) so the muon has a
production vertex at the origin. Event number = index; momentum blocks are consecutive.
"""

import sys

import numpy as np
import pyhepmc

MOMENTA_GEV = (1.0, 2.0, 5.0, 10.0, 20.0, 50.0)
THETA_DEG = (80.0, 100.0)
MUON_MASS = 0.1056583755


def main(out: str, n: int = 1000, seed: int = 1) -> None:
    rng = np.random.default_rng(seed)
    with pyhepmc.open(out, "w", format="HepMC3") as f:
        evt_no = 0
        for p in MOMENTA_GEV:
            for _ in range(n):
                th = np.radians(rng.uniform(*THETA_DEG))
                ph = rng.uniform(0, 2 * np.pi)
                px, py, pz = p * np.sin(th) * np.cos(ph), p * np.sin(th) * np.sin(ph), p * np.cos(th)
                e = np.hypot(p, MUON_MASS)
                ev = pyhepmc.GenEvent(pyhepmc.Units.GEV, pyhepmc.Units.MM)
                ev.event_number = evt_no
                beam = pyhepmc.GenParticle((0, 0, e, e), 11, 4)
                mu = pyhepmc.GenParticle((px, py, pz, e), 13, 1)
                mu.generated_mass = MUON_MASS
                v = pyhepmc.GenVertex((0, 0, 0, 0))
                v.add_particle_in(beam)
                v.add_particle_out(mu)
                ev.add_vertex(v)
                f.write(ev)
                evt_no += 1


if __name__ == "__main__":
    main(sys.argv[1], *(int(a) for a in sys.argv[2:]))
