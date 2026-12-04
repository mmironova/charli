"""Whizard processes for the 10 TeV muon collider samples (samples.MUCOLL_SAMPLES).

Whizard 3.1.5 (Key4hep 2026-04-08, the version of the 10 TeV MUSIC study,
arXiv:2609.08392 Sec. 4.1) generates the hard process with the Higgs boson stable and
writes LHE; Pythia 8 (DelphesPythia8 reading the LHE) decays the Higgs as the sample asks,
showers and hadronises. As in the published 10 TeV studies: no initial-state radiation,
no beamstrahlung, no beam energy spread (Whizard's defaults).

Process definitions:
- nnh  mu+ mu- -> H nu nubar, all neutrino flavours, M(nu nubar) > 150 GeV (removes ZH,
       Z -> nu nubar): mucoll-benchmarks generation/signal/whizard/mumu_H_bb_10TeV.sin.
- mmh  mu+ mu- -> H mu+ mu-, M(mu+ mu-) > 150 GeV (removes ZH, Z -> mu mu): ZZ fusion.
- nnqq mu+ mu- -> q qbar nu nubar (q = u d s c b), no Higgs diagrams.
- mnqq_lost  single W with the muon lost down the nozzle: gamma mu+ -> nubar q qbar', the photon
       from the mu- beam in the equivalent-photon approximation (Whizard EPA, muon mass,
       Q_max = 875 GeV = E_beam * sin 10 deg, i.e. the muon inside the 10 deg nozzle). The
       charge-conjugate configuration is its mirror image (z -> -z); the analysis is symmetric
       in z and charge, so its cross-section is doubled (CROSS_SECTION_FACTOR) instead.
       The full mu+ mu- -> mu nu q qbar' matrix element is numerically unstable in this region:
       at 5 TeV the photon virtuality reaches ~1e-10 GeV^2 and Whizard returned 2.9 mub (stable
       to 3 %, but ~1e5 too large; all weight at theta_mu < 0.01 deg, on-shell W).
- mnqq_vis   single W with the muon in the detector: mu+ mu- -> q qbar' mu nu, both charges, the
       outgoing muon in 10-170 deg (removed by the lepton veto when p_mu > 20 GeV).
- mmqq mu+ mu- -> q qbar mu+ mu-, no Higgs diagrams.
Background quarks: M(q qbar) > 75 GeV, 7 < theta < 173 deg, pT > 15 GeV (looser than the
reconstructed selection: two jets with pT > 40 GeV in 10-170 deg and 100 < m_jj < 150 GeV;
reconstructed dijet masses lie at or below the parton mass, and without the mass cut the
samples are dominated by on-shell W and Z decays, which leaves few MC events with huge
weights in the fit window). Quarks are massless in
the hard process (Whizard requires equal masses within a flavour sum); the muon keeps its
mass, which regularises the collinear photon exchange of the mu nu qq and mu mu qq processes.

Whizard parallelises its integration with OpenMP and takes every core it is given:
it always runs with OMP_NUM_THREADS = 1 here (one sample chunk per core).
"""

from __future__ import annotations

import os
import re
import subprocess
from pathlib import Path

HEADER = """\
model = SM
me = 0
mmu = 0.1057 GeV
ms = 0
mc = 0
mb = 0
mH = 125 GeV
wH = 0.00407 GeV
alias NNU = nue:numu:nutau
alias ANU = nuebar:numubar:nutaubar
alias quark = u:d:s:c:b
alias antiq = U:D:S:C:B
sqrts = 10 TeV
"""

QUARK_CUTS = ("all M > 75 GeV [quark, antiq] and all 7 degree < Theta < 173 degree [quark:antiq] "
              "and all Pt > 15 GeV [quark:antiq]")

PROCESSES = {
    "nnh": ('process nnh = "e2", "E2" => "H", NNU, ANU', "all M > 150 GeV [NNU, ANU]"),
    "mmh": ('process mmh = "e2", "E2" => "H", "e2", "E2"', 'all M > 150 GeV ["e2", "E2"]'),
    "nnqq": ('process nnqq = "e2", "E2" => quark, antiq, NNU, ANU { $restrictions = "!H" }', QUARK_CUTS),
    "mnqq_lost": ('process mnqq_lost = "A", "E2" => quark, antiq, numubar { $restrictions = "!H" }', QUARK_CUTS),
    "mnqq_vis": ('process mnqq_vis = "e2", "E2" => (quark, antiq, "e2", numubar) + (quark, antiq, "E2", numu) '
                 '{ $restrictions = "!H" }',
                 QUARK_CUTS + ' and all 10 degree < Theta < 170 degree ["e2":"E2"]'),
    "mmqq": ('process mmqq = "e2", "E2" => quark, antiq, "e2", "E2" { $restrictions = "!H" }', QUARK_CUTS),
}

# Beam setup per process (default: mu+ mu- at sqrts, no structure functions).
BEAMS = {"mnqq_lost": ('beams = "e2", "E2" => epa, none\nepa_mass = mmu\nepa_x_min = 1e-6\n'
                       "epa_q_min = mmu\nepa_q_max = 875 GeV\n")}
# Factor applied to the integrated cross-section (charge-conjugate mirror configuration).
CROSS_SECTION_FACTOR = {"mnqq_lost": 2.0}
# Extra Pythia settings per process. mnqq_lost: the LHE event is the hard process
# gamma mu+ -> nubar q qbar' without the photon-emitting muon (it goes down the nozzle and
# is not detected), so Pythia's event check (energy and charge against the mu+ mu- beams)
# fails for every event; showering and hadronisation are not affected. Keeping the beams in
# the LHE instead (?keep_beams, status -9) makes Pythia abort (mother/daughter mismatch).
PYTHIA_EXTRA = {"mnqq_lost": "Check:event = off"}

# Integration: adaptation then accumulation (calls per iteration).
ITERATIONS = '10:200000:"gw", 5:400000'


def sindarin(process: str, seed: int, n_events: int) -> str:
    """Integrate, then generate n_events unweighted events (none: integration only)."""
    line, cuts = PROCESSES[process]
    text = (HEADER + BEAMS.get(process, "") + f"seed = {seed}\n{line}\ncuts = {cuts}\ncompile\n"
            f"integrate ({process}) {{ iterations = {ITERATIONS} }}\n")
    if n_events:
        text += f'n_events = {n_events}\nsample_format = lhef\n$sample = "{process}"\nsimulate ({process})\n'
    return text


def pythia_card(lhe: Path, n_events: int, seed: int, decay_lines: str | None) -> str:
    """DelphesPythia8 card: read the LHE file, decay the Higgs, shower, hadronise."""
    return (f"Main:numberOfEvents = {n_events}\nBeams:frameType = 4\nBeams:LHEF = {lhe}\n"
            "PDF:lepton = off\nPartonLevel:ISR = off\nPartonLevel:MPI = off\n"
            + (decay_lines + "\n" if decay_lines else "")
            + f"Random:setSeed = on\nRandom:seed = {seed}\n"
            "Next:numberCount = 0\nNext:numberShowInfo = 0\nNext:numberShowProcess = 0\nNext:numberShowEvent = 0\n")


_ROW = re.compile(r"^\s*(\d+)\s+(\d+)\s+([\d.]+E[+-]\d+)\s+([\d.]+E[+-]\d+)\s+[\d.]+\s+[\d.]+\*?\s+[\d.]+"
                  r"\s+([\d.]+)\s+(\d+)\s*$")


def cross_section_fb(log: Path) -> tuple[float, float]:
    """Whizard's integrated cross-section and its error (fb): the last accumulated row of
    the integration table (the one with chi2 and the number of iterations)."""
    rows = [m for m in map(_ROW.match, log.read_text(errors="replace").splitlines()) if m]
    if not rows:
        raise RuntimeError(f"no integration result in {log}")
    return float(rows[-1].group(3)), float(rows[-1].group(4))


def run(process: str, seed: int, n_events: int, workdir: Path) -> tuple[Path, float, float]:
    """Integrate and generate n_events unweighted events in workdir; return (LHE file,
    cross-section fb, error fb)."""
    workdir.mkdir(parents=True, exist_ok=True)
    (workdir / "run.sin").write_text(sindarin(process, seed, n_events))
    log = workdir / "whizard.log"
    with open(log, "w") as f:
        rc = subprocess.run(["whizard", "run.sin"], cwd=workdir, stdout=f, stderr=subprocess.STDOUT,
                            env=dict(os.environ, OMP_NUM_THREADS="1")).returncode
    lhe = workdir / f"{process}.lhe"
    if rc != 0 or not lhe.exists():
        raise RuntimeError(f"whizard {process} (seed {seed}) failed ({rc}); see {log}")
    sigma, err = cross_section_fb(log)
    return lhe, sigma, err


def integrate(process: str, seed: int, workdir: Path) -> tuple[float, float]:
    """Integration only (cross-section check); returns (cross-section fb, error fb)."""
    workdir.mkdir(parents=True, exist_ok=True)
    (workdir / "run.sin").write_text(sindarin(process, seed, 0))
    log = workdir / "whizard.log"
    with open(log, "w") as f:
        rc = subprocess.run(["whizard", "run.sin"], cwd=workdir, stdout=f, stderr=subprocess.STDOUT,
                            env=dict(os.environ, OMP_NUM_THREADS="1")).returncode
    if rc != 0:
        raise RuntimeError(f"whizard {process} integration failed ({rc}); see {log}")
    return cross_section_fb(log)


if __name__ == "__main__":
    import argparse
    import json
    from concurrent.futures import ProcessPoolExecutor

    ap = argparse.ArgumentParser(description="Integrate the muon collider processes (cross-section check).")
    ap.add_argument("workdir", type=Path)
    ap.add_argument("--processes", nargs="*", default=list(PROCESSES))
    ap.add_argument("--seed", type=int, default=900000)
    a = ap.parse_args()
    with ProcessPoolExecutor(max_workers=len(a.processes)) as pool:
        futures = {p: pool.submit(integrate, p, a.seed, a.workdir / p) for p in a.processes}
        results = {}
        for p, fut in futures.items():
            try:
                s, e = fut.result()
                results[p] = {"sigma_fb": s, "error_fb": e, "rel_error": e / s}
            except Exception as exc:  # report every process
                results[p] = {"error": str(exc)}
            print(p, results[p], flush=True)
    (a.workdir / "cross_sections.json").write_text(json.dumps(results, indent=2))
