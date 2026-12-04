"""Signal and background samples for ZH at sqrt(s) = 240 GeV, Z -> ee, mumu, nunu.

Cross-sections are FCC's official winter2023 values, read from
/cvmfs/fcc.cern.ch/FCCDicts/FCCee_procDict_winter2023_IDEA.json (Whizard for
"wzp6_*", Pythia8 for "p8_*"). They are the cross-sections of the unfiltered
processes; for samples generated with a decay filter the effective
cross-section is ``cross_section_pb * filter efficiency``, where the efficiency
is measured during generation and stored in the generator manifest.

Generator-level events come from two sources, both produced once and shared by
every design point (see detopt/generate.py):

- "stdhep": FCC's official winter2023 Whizard+Pythia6 files on EOS,
  root://eospublic.cern.ch//eos/experiment/fcc/ee/generation/stdhep/winter2023/<name>/
- "pythia8": FCC's official winter2023 Pythia8 card (cards/pythia/<name>.cmd,
  copied from HEP-FCC/FCC-config branch winter2023), generated here with fixed
  seeds. FCC kept no generator-level files for these.

Muon collider (10 TeV, MAIA): MUCOLL_SAMPLES, source "whizard" (detopt/whizard.py).
Whizard 3.1.5 generates the hard process (Higgs stable), Pythia 8 decays the Higgs as the
sample asks, showers and hadronises (DelphesPythia8 reading the LHE file). Their
cross-section is Whizard's, times the YR4 branching ratio of the forced Higgs decay
(HIGGS_BR), and is written to the generator manifest.
"""

from __future__ import annotations

from dataclasses import dataclass

EOS_SERVER = "root://eospublic.cern.ch"
EOS_STDHEP_DIR = "/eos/experiment/fcc/ee/generation/stdhep/winter2023"


# Truth-level missing-momentum filter (Z(nunu)H-like events). Visible system: stable,
# non-neutrino particles with |cos theta| < COS_ACCEPTANCE. Keep events with recoil
# mass of the visible system > MREC_MIN and |cos theta_visible| < COS_MAX. Looser than
# the reconstructed nunu selection (m_rec > 40 GeV, |cos theta_jj| < 0.85); every
# analysis stores the same truth quantities, so the looseness can be checked.
MISSING_FILTER = {"COS_ACCEPTANCE": 0.995, "MREC_MIN": 25.0, "COS_MAX": 0.95}


def passes_missing_filter(mrec, cos_theta):
    """Works on floats and numpy arrays."""
    return (mrec > MISSING_FILTER["MREC_MIN"]) & (abs(cos_theta) < MISSING_FILTER["COS_MAX"])


@dataclass(frozen=True)
class Sample:
    name: str
    role: str  # "signal", "background", or "tagger" (tagger training/testing only, not in the fit)
    cross_section_pb: float | None  # unfiltered, from the winter2023 procDict (None: from generation)
    source: str  # "stdhep", "pythia8" or "whizard"
    # pythia8 only: keep events where exactly one of the two bosons with this
    # PDG id decays to quarks (d, u, s, c, b) and the other to leptons or
    # neutrinos (e, mu, tau and their neutrinos).
    filter_boson: int | None = None
    # pythia8 only: Random:seed of chunk k is seed_base + k.
    seed_base: int | None = None
    note: str = ""
    # pythia8 only: card name in cards/pythia (default: the sample name).
    pythia_card: str | None = None
    # pythia8 only: apply MISSING_FILTER at generation.
    filter_missing: bool = False
    # Name of the inclusive sample whose events passing this sample's filter are
    # dropped in the analysis (this sample covers that region with more MC).
    overlaps: str | None = None
    # Events simulated per design = events_scale * n_events (more MC where it is needed).
    events_scale: int = 1
    # Muon collider ("whizard" source) only:
    collider: str = "fcc-ee"
    whizard_process: str | None = None  # process in detopt/whizard.py PROCESSES
    # Higgs decay forced in Pythia (HIGGS_DECAYS key); None: Pythia's inclusive decays.
    higgs_decay: str | None = None
    # Keep events whose Higgs decay products all lie in HIGGS_FILTER_THETA_DEG.
    filter_higgs: bool = False

    @property
    def eos_dir(self) -> str:
        return f"{EOS_STDHEP_DIR}/{self.name}"


def _wzp6(name: str, xsec: float, role: str, note: str = "") -> Sample:
    return Sample(name, role, xsec, "stdhep", note=note)


SAMPLES: tuple[Sample, ...] = (
    # Signal: ZH with H -> cc, bb, gg; Z -> ee, mumu, nunu (nunu includes WW fusion).
    _wzp6("wzp6_ee_eeH_Hcc_ecm240", 0.000207, "signal"),
    _wzp6("wzp6_ee_mumuH_Hcc_ecm240", 0.0001956, "signal"),
    _wzp6("wzp6_ee_nunuH_Hcc_ecm240", 0.001335, "signal"),
    _wzp6("wzp6_ee_eeH_Hbb_ecm240", 0.004171, "signal"),
    _wzp6("wzp6_ee_mumuH_Hbb_ecm240", 0.00394, "signal"),
    _wzp6("wzp6_ee_nunuH_Hbb_ecm240", 0.0269, "signal"),
    _wzp6("wzp6_ee_eeH_Hgg_ecm240", 0.0005863, "signal"),
    _wzp6("wzp6_ee_mumuH_Hgg_ecm240", 0.0005538, "signal"),
    _wzp6("wzp6_ee_nunuH_Hgg_ecm240", 0.003782, "signal"),
    # Other Higgs decays: inclusive ZH samples; H -> bb, cc, gg events are
    # removed in the analysis using the MC truth, to avoid double counting.
    _wzp6("wzp6_ee_eeH_ecm240", 0.0071611, "background", "veto H->bb/cc/gg in analysis"),
    _wzp6("wzp6_ee_mumuH_ecm240", 0.0067643, "background", "veto H->bb/cc/gg in analysis"),
    _wzp6("wzp6_ee_nunuH_ecm240", 0.046191, "background", "veto H->bb/cc/gg in analysis"),
    # Diboson and two-fermion backgrounds.
    Sample("p8_ee_ZZ_ecm240", "background", 1.35899, "pythia8", filter_boson=23,
           seed_base=230000, note="filtered: one Z -> qq, the other -> ll/tautau/nunu"),
    Sample("p8_ee_WW_ecm240", "background", 16.4385, "pythia8", filter_boson=24,
           seed_base=240000, note="filtered: one W -> qq', the other -> l nu (l = e, mu, tau)"),
    Sample("p8_ee_WW_missing_ecm240", "background", 16.4385, "pythia8", filter_boson=24,
           filter_missing=True, seed_base=620000, pythia_card="p8_ee_WW_ecm240",
           overlaps="p8_ee_WW_ecm240", events_scale=4,
           note="WW -> qq' l nu with MISSING_FILTER; replaces the passing events of p8_ee_WW_ecm240"),
    Sample("p8_ee_Zqq_ecm240", "background", 52.6539, "pythia8",
           seed_base=10000, note="Z/gamma* -> qq, unfiltered"),
    Sample("p8_ee_Zqq_missing_ecm240", "background", 52.6539, "pythia8",
           seed_base=520000, pythia_card="p8_ee_Zqq_ecm240", filter_missing=True,
           overlaps="p8_ee_Zqq_ecm240",
           note="Z/gamma* -> qq with MISSING_FILTER; replaces the passing events of p8_ee_Zqq_ecm240"),
    _wzp6("wzp6_ee_nuenueZ_ecm240", 0.033274, "background", "nunu channel"),
    # Z/gamma* -> ll (ll channel) and ZH with Z -> qq (here Z -> uu, dd only; nunu channel).
    _wzp6("wzp6_ee_ee_Mee_30_150_ecm240", 8.305, "background", "Z/gamma* -> ee, 30 < m_ee < 150 GeV"),
    _wzp6("wzp6_ee_mumu_ecm240", 5.288, "background", "Z/gamma* -> mumu"),
    _wzp6("wzp6_ee_qqH_Hbb_ecm240", 0.03107, "background", "Z(uu, dd)H, H -> bb"),
    _wzp6("wzp6_ee_qqH_Hcc_ecm240", 0.001542, "background", "Z(uu, dd)H, H -> cc"),
    _wzp6("wzp6_ee_qqH_Hgg_ecm240", 0.004367, "background", "Z(uu, dd)H, H -> gg"),
    # Light-quark and tau Higgs decays: tagger training and testing only (in the fit they
    # are part of the inclusive ZH samples).
    _wzp6("wzp6_ee_nunuH_Hss_ecm240", 1.109e-05, "tagger"),
    _wzp6("wzp6_ee_nunuH_Huu_ecm240", 4.158e-09, "tagger"),
    _wzp6("wzp6_ee_nunuH_Hdd_ecm240", 9.702e-09, "tagger"),
    _wzp6("wzp6_ee_nunuH_Htautau_ecm240", 0.002897, "tagger"),
)

# ----------------------------------------------------------------- muon collider (10 TeV)
# Higgs branching ratios, LHC Higgs WG YR4 (de Florian et al., arXiv:1610.07922), the
# values the MAIA/MUSIC 10 TeV studies use (arXiv:2609.08392 Sec. 4.1). "light": u, d, s
# (tagger training only; H -> ss dominates, not in YR4, about 2.5e-4). "other": all but
# bb, cc, gg, with Pythia's relative branching ratios among them.
HIGGS_BR = {"bb": 0.5809, "cc": 0.02884, "gg": 0.08180, "tautau": 0.06256, "light": 2.5e-4}
HIGGS_BR["other"] = 1.0 - HIGGS_BR["bb"] - HIGGS_BR["cc"] - HIGGS_BR["gg"]
# Pythia settings forcing each decay (lines appended to the generation card).
HIGGS_DECAYS = {
    "bb": "25:onMode = off\n25:onIfAny = 5", "cc": "25:onMode = off\n25:onIfAny = 4",
    "gg": "25:onMode = off\n25:onIfAny = 21", "tautau": "25:onMode = off\n25:onIfAny = 15",
    "light": "25:onMode = off\n25:onIfAny = 1 2 3", "other": "25:offIfAny = 4 5 21",
}
# Generator-level Higgs acceptance (filter_higgs): looser than the reconstructed jets'
# 10 < theta < 170 deg (MAIA nozzles, analysis.py).
HIGGS_FILTER_THETA_DEG = (7.0, 173.0)


def _mucoll(name: str, role: str, process: str, seed_base: int, decay: str | None = None,
            filter_higgs: bool = False, note: str = "") -> Sample:
    return Sample(name, role, None, "whizard", seed_base=seed_base, note=note, collider="muon-collider",
                  whizard_process=process, higgs_decay=decay, filter_higgs=filter_higgs)


MUCOLL_SAMPLES: tuple[Sample, ...] = (
    # WW fusion, mu+ mu- -> H nu nubar (all neutrino flavours; M(nu nubar) > 150 GeV removes
    # ZH, Z -> nu nubar), as in mucoll-benchmarks generation/signal/whizard/mumu_H_bb_10TeV.sin.
    _mucoll("mucoll_nunuH_Hbb", "signal", "nnh", 710000, "bb", True),
    _mucoll("mucoll_nunuH_Hcc", "signal", "nnh", 720000, "cc", True),
    _mucoll("mucoll_nunuH_Hgg", "signal", "nnh", 730000, "gg", True),
    _mucoll("mucoll_nunuH_Hother", "background", "nnh", 740000, "other", True,
            note="H -> everything but bb, cc, gg; fixed to the SM in the fit"),
    _mucoll("mucoll_nunuH_Hlight", "tagger", "nnh", 750000, "light", True, note="tagger training only"),
    _mucoll("mucoll_nunuH_Htautau", "tagger", "nnh", 760000, "tautau", True, note="tagger training only"),
    # ZZ fusion, mu+ mu- -> H mu+ mu-, inclusive decays: extra signal (its muons go down the
    # nozzles; MAIA has no forward muon system), split by the true Higgs decay in analysis.py.
    _mucoll("mucoll_mumuH", "signal", "mmh", 770000, None, True, note="ZZ fusion, inclusive Higgs decays"),
    # Backgrounds (no Higgs diagrams), as in arXiv:2609.08392 Table 2.
    _mucoll("mucoll_nunuqq", "background", "nnqq", 810000, note="qq nu nu (dominated by Z -> qq)"),
    _mucoll("mucoll_munuqq_lost", "background", "mnqq_lost", 820000,
            note="qq mu nu (single W), muon lost in the nozzle: EPA photon, cross-section x 2 (both charges)"),
    _mucoll("mucoll_munuqq_vis", "background", "mnqq_vis", 840000,
            note="qq mu nu (single W), muon in 10-170 deg: full matrix element"),
    _mucoll("mucoll_mumuqq", "background", "mmqq", 830000, note="qq mu mu"),
)

BY_NAME = {s.name: s for s in SAMPLES + MUCOLL_SAMPLES}
FOR_COLLIDER = {"fcc-ee": SAMPLES, "muon-collider": MUCOLL_SAMPLES}


def get(names: list[str] | None = None, collider: str = "fcc-ee") -> list[Sample]:
    """Samples by name, in table order; all samples of the collider if names is None."""
    table = FOR_COLLIDER[collider]
    if names is None:
        return list(table)
    unknown = [n for n in names if n not in BY_NAME]
    if unknown:
        raise KeyError(f"unknown samples: {unknown}")
    return [s for s in SAMPLES + MUCOLL_SAMPLES if s.name in set(names)]
