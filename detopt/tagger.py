"""Jet-flavour tagger, retrained for every design point.

Default (DETOPT_TAGGER=detopt): a small Deep Sets network with b, c, uds (Q), g and
tau outputs, trained on this design's own simulation. The tau class keeps tau-lepton
jets (from H -> tautau and W -> tau nu) out of the c-like categories; g and uds are
separate so that H -> gg has its own categories, as in the note's analysis II.

- Inputs per jet: up to N_TRACKS charged constituents, sorted by |3D impact-
  parameter significance|, each with TRACK_FEATURES (impact parameters d0, z0
  with respect to the MC primary vertex, their uncertainties and
  significances, and the track's energy fraction and angles to the jet axis);
  plus JET_FEATURES (jet energy, mass, |cos theta|, numbers of charged and
  neutral constituents). Computed in the analysis ntuples with FCCAnalyses'
  JetConstituentsUtils, the same functions the stock tagger uses.
- Training jets: both jets of Z(nunu)H events after the nunu selection, from
  TRAINING_SAMPLES; the label is the generated Higgs decay (as in FCC's own
  training). The same events for every design: events with an even generator
  index (position in their generator chunk) train, odd ones are scored.
  Training events are never scored and never enter the analysis.
- Same architecture, hyperparameters, seed and CPU thread count for every
  design; deterministic algorithms. Trains in a few minutes on CPU.

DETOPT_TAGGER=stock instead uses the stock FCC ParticleNet model
(IDEA_240_dolores_12_04_2023, 7 outputs) as computed in the ntuples; it was
trained on 2023 software and is known to mismatch today's simulation (see
docs/fcc_ee_analysis.md). DETOPT_STOCK_SCORES=1 computes the stock scores as well, for
comparisons.
"""

from __future__ import annotations

import json
import os
import shutil
import subprocess
import sys
import time
from pathlib import Path

import numpy as np

# ----------------------------------------------------------------- configuration
TAGGER_VERSION = 5
CLASSES = ("B", "C", "Q", "G", "TAU")  # Q = u, d, s
TRAINING_SAMPLES = {
    "wzp6_ee_nunuH_Hbb_ecm240": "B",
    "wzp6_ee_nunuH_Hcc_ecm240": "C",
    "wzp6_ee_nunuH_Hgg_ecm240": "G",
    "wzp6_ee_nunuH_Hss_ecm240": "Q",
    "wzp6_ee_nunuH_Huu_ecm240": "Q",
    "wzp6_ee_nunuH_Hdd_ecm240": "Q",
    "wzp6_ee_nunuH_Htautau_ecm240": "TAU",
    # Muon collider (10 TeV, MAIA): WW-fusion H nu nubar with forced Higgs decays.
    "mucoll_nunuH_Hbb": "B",
    "mucoll_nunuH_Hcc": "C",
    "mucoll_nunuH_Hgg": "G",
    "mucoll_nunuH_Hlight": "Q",
    "mucoll_nunuH_Htautau": "TAU",
}
TRAINING_CHANNEL = "nunu"
# Channel whose ntuples train the tagger, per collider (FCC-ee: nunu; muon collider: vbf).
TRAINING_CHANNELS = ("nunu", "vbf")
N_TRACKS = 25
TRACK_FEATURES = ("d0", "z0", "sigma_d0", "sigma_z0", "sip2d", "sip3d", "jetdist_sig",
                  "erel_log", "thetarel", "phirel")
JET_FEATURES = ("e", "mass", "abs_cos_theta", "n_charged", "n_neutral")
# Category purity edges (analysis.categorise) for this tagger, set per design at fixed
# signal efficiencies: among true flavour-F training events (both jets of Z(nunu)H,
# H -> F) whose largest summed score is F, the fraction below the low edge and the
# fraction above the high edge. B and C: the splits the note's edges (Table 13) give
# the stock tagger on our baseline simulation (B 10/58/32 %, C 18/64/18 %). The stock
# tagger is mismatched for g and s jets in our simulation (99 % of its G-led H -> gg
# events fall below the note's low G edge), so Q and G use the C split.
PURITY_EFFICIENCIES = {"B": (0.10, 0.32), "C": (0.18, 0.18), "Q": (0.18, 0.18), "G": (0.18, 0.18)}
MIN_EVENTS_FOR_EDGES = 20

# v5: 40 epochs with a cosine learning-rate decay to zero (v4: 20 epochs at a constant
# rate stopped before convergence, and the last-epoch jitter made sigma_mu_hcc vary by
# 0.10 % between training seeds on identical events).
HYPER = {"epochs": 40, "batch": 1024, "lr": 1e-3, "lr_schedule": "cosine", "phi": (64, 64, 64), "rho": (128, 64),
         "validation_fraction": 0.1, "threads": 16}

# ----------------------------------------------------------------- stock model
STOCK_MODEL_NAME = "IDEA_240_dolores_12_04_2023"
STOCK_MODEL_EOS = (
    "root://eospublic.cern.ch//eos/experiment/fcc/ee/jet_flavour_tagging/winter2023/models/"
    f"{STOCK_MODEL_NAME}/fccee_flavtagging_edm4hep_wc"
)
STOCK_CLASSES = ("G", "U", "S", "C", "B", "TAU", "D")  # output order of the stock model

COLLECTIONS = {
    "GenParticles": "Particle",
    "PFParticles": "ReconstructedParticles",
    "PFTracks": "EFlowTrack",
    "PFPhotons": "EFlowPhoton",
    "PFNeutralHadrons": "EFlowNeutralHadron",
    "TrackState": "_EFlowTrack_trackStates",
    "TrackerHits": "TrackerHits",
    "CalorimeterHits": "CalorimeterHits",
    "dNdx": "EFlowTrack_dNdx",
    "PathLength": "EFlowTrack_L",
    "Bz": "magFieldBz",
}

PRIMARY_VERTEX_CPP = r"""
TLorentzVector detopt_primary_vertex(const ROOT::VecOps::RVec<edm4hep::MCParticleData>& mc) {
  // Most common production vertex of generator-status-1 particles: all prompt
  // particles share it exactly. Works for Whizard (no status-21 entries) and Pythia8.
  std::map<std::tuple<float, float, float>, std::pair<int, float>> count;
  for (const auto& p : mc) {
    if (p.generatorStatus != 1) continue;
    auto& c = count[{p.vertex.x, p.vertex.y, p.vertex.z}];
    c.first += 1;
    c.second = p.time;
  }
  TLorentzVector best(0, 0, 0, 0);
  int n = -1;
  for (const auto& [v, c] : count)
    if (c.first > n) { n = c.first; best.SetXYZT(std::get<0>(v), std::get<1>(v), std::get<2>(v), c.second); }
  return best;
}
"""

# Fixed-size input blocks for one jet (row-major N_TRACKS x TRACK_FEATURES, zero padded).
INPUTS_CPP = r"""
using RVF = ROOT::VecOps::RVec<float>;
using RVVF = ROOT::VecOps::RVec<ROOT::VecOps::RVec<float>>;
RVF detopt_track_block(int j, int nt, const RVVF& q, const RVVF& dxy, const RVVF& dz, const RVVF& dxydxy,
                       const RVVF& dzdz, const RVVF& sip2d, const RVVF& sip3d, const RVVF& jds,
                       const RVVF& erel, const RVVF& threl, const RVVF& phrel) {
  const int nf = 10;
  RVF out(nt * nf, 0.f);
  if (j < 0 || j >= (int)q.size()) return out;
  std::vector<int> idx;
  // Charged constituents only; a track with non-finite parameters (TrackCovariance can
  // return NaN at the edge of the MAIA acceptance) is skipped. FCC-ee has none.
  for (int i = 0; i < (int)q[j].size(); ++i)
    if (q[j][i] != 0 && std::isfinite(dxy[j][i]) && std::isfinite(dz[j][i]) && std::isfinite(dxydxy[j][i]) &&
        std::isfinite(dzdz[j][i]) && std::isfinite(sip2d[j][i]) && std::isfinite(sip3d[j][i]) && std::isfinite(jds[j][i]))
      idx.push_back(i);
  std::stable_sort(idx.begin(), idx.end(), [&](int a, int b) { return std::abs(sip3d[j][a]) > std::abs(sip3d[j][b]); });
  for (int k = 0; k < (int)idx.size() && k < nt; ++k) {
    const int i = idx[k];
    const float v[nf] = {dxy[j][i], dz[j][i], std::sqrt(std::max(dxydxy[j][i], 0.f)), std::sqrt(std::max(dzdz[j][i], 0.f)),
                         sip2d[j][i], sip3d[j][i], jds[j][i], erel[j][i], threl[j][i], phrel[j][i]};
    for (int f = 0; f < nf; ++f) out[k * nf + f] = v[f];
  }
  return out;
}
RVF detopt_jet_block(int j, const ROOT::VecOps::RVec<float>& e, const ROOT::VecOps::RVec<float>& m,
                     const ROOT::VecOps::RVec<float>& theta, const RVVF& q) {
  RVF out(5, 0.f);
  if (j < 0 || j >= (int)e.size()) return out;
  int nc = 0, nn = 0;
  for (float c : q[j]) (c != 0 ? nc : nn)++;
  out[0] = e[j]; out[1] = m[j]; out[2] = std::abs(std::cos(theta[j])); out[3] = nc; out[4] = nn;
  return out;
}
"""


def mode() -> str:
    return os.environ.get("DETOPT_TAGGER", "detopt")


def stock_scores_wanted() -> bool:
    return mode() == "stock" or os.environ.get("DETOPT_STOCK_SCORES") == "1"


def classes() -> tuple[str, ...]:
    return STOCK_CLASSES if mode() == "stock" else CLASSES


def description() -> dict:
    if mode() == "stock":
        return {
            "name": f"stock FCC ParticleNet {STOCK_MODEL_NAME}",
            "retrained_per_design": False,
            "validated": False,
            "note": "trained on 2023 software; z0 resolution and time of flight differ from today's simulation",
        }
    return {"name": f"detopt Deep Sets b/c/uds/g/tau v{TAGGER_VERSION}", "retrained_per_design": True,
            "validated": False, "inputs": list(TRACK_FEATURES) + list(JET_FEATURES)}


# ----------------------------------------------------------------- ntuple-stage helpers
def stock_model_dir() -> Path:
    gen = os.environ.get("DETOPT_GEN")
    if not gen:
        raise RuntimeError("DETOPT_GEN is not set; source setup.sh")
    return Path(gen) / "_models" / STOCK_MODEL_NAME


def ensure_stock_model() -> tuple[Path, Path]:
    """Download the stock model once (into $DETOPT_GEN/_models); return (json, onnx)."""
    d = stock_model_dir()
    d.mkdir(parents=True, exist_ok=True)
    paths = []
    for ext in ("json", "onnx"):
        local = d / f"fccee_flavtagging_edm4hep_wc.{ext}"
        if not local.exists():
            subprocess.run(["xrdcp", "--nopbar", f"{STOCK_MODEL_EOS}.{ext}", str(local)], check=True)
        paths.append(local)
    return paths[0], paths[1]


def fccanalyses_python() -> Path:
    exe = shutil.which("fccanalysis")
    if exe is None:
        raise RuntimeError("fccanalysis not found: run inside the container")
    return Path(exe).resolve().parent.parent / "python"


def define_inputs(df, jets: str, constituents: str):
    """Define per-constituent features (FCCAnalyses) and the fixed-size tagger input blocks.

    Needs a column ``jj`` with the leading-jet index ``jj.lead`` (analysis.detopt_dijet).
    Returns (df, helper); the helper is needed for the stock scores.
    """
    import ROOT  # noqa: PLC0415

    sys.path.insert(0, str(fccanalyses_python()))
    from addons.ONNXRuntime.jetFlavourHelper import JetFlavourHelper  # noqa: PLC0415

    if not hasattr(ROOT, "detopt_primary_vertex"):
        ROOT.gInterpreter.Declare(PRIMARY_VERTEX_CPP)
        ROOT.gInterpreter.Declare(INPUTS_CPP)
    helper = JetFlavourHelper(COLLECTIONS, jets, constituents, "")
    helper.definition["pv"] = f"detopt_primary_vertex({COLLECTIONS['GenParticles']})"
    df = helper.define(df)
    args = ("pfcand_charge, pfcand_dxy, pfcand_dz, pfcand_dxydxy, pfcand_dzdz, pfcand_btagSip2dSig, "
            "pfcand_btagSip3dSig, pfcand_btagJetDistSig, pfcand_erel_log, pfcand_thetarel, pfcand_phirel")
    for k, idx in (("j1", "jj.lead"), ("j2", "1 - jj.lead")):
        df = df.Define(f"{k}_trk", f"detopt_track_block({idx}, {N_TRACKS}, {args})")
        df = df.Define(f"{k}_jet", f"detopt_jet_block({idx}, jet_e, jet_mass, jet_theta, pfcand_charge)")
    return df, helper


def add_stock_scores(df, helper):
    """Stock model scores per jet: columns ``j1_<class>``, ``j2_<class>`` (STOCK_CLASSES)."""
    preproc, model = ensure_stock_model()
    df = helper.inference(str(preproc), str(model), df)
    for c in STOCK_CLASSES:
        df = df.Define(f"j1_{c}", f"recojet_is{c}[jj.lead]").Define(f"j2_{c}", f"recojet_is{c}[1 - jj.lead]")
    return df, [f"j{k}_{c}" for k in (1, 2) for c in STOCK_CLASSES]


# ----------------------------------------------------------------- train / score split
def segment_offsets(run_dir: Path) -> dict[str, int]:
    """Generator index of the first event of every simulation output ("<sample>/<stem>")."""
    manifest = json.loads((Path(run_dir) / "sim" / "manifest.json").read_text())
    out = {}
    for sample, info in manifest["samples"].items():
        for part in info["parts"]:
            for seg in part["segments"]:
                out[f"{sample}/{Path(seg['output']).name.split('.')[0]}"] = seg["first"]
    return out


def ntuple_key(ntuple: Path) -> str:
    """"<sample>/<sim stem>" of an ntuple <sample>/<sim stem>_<channel>.root."""
    p = Path(ntuple)
    return f"{p.parent.name}/{p.stem.rsplit('_', 1)[0]}"


def training_mask(sample: str, generator_index: np.ndarray) -> np.ndarray:
    """True for training events: even generator index in a training sample. Never scored."""
    generator_index = np.asarray(generator_index)
    if sample not in TRAINING_SAMPLES:
        return np.zeros(generator_index.shape, bool)
    return generator_index % 2 == 0


def score_path(run_dir: Path, ntuple: Path) -> Path:
    return Path(run_dir) / "tagged" / Path(ntuple).parent.name / (Path(ntuple).stem + ".npz")


# ----------------------------------------------------------------- data
def _read(ntuple: Path, columns: list[str]) -> dict[str, np.ndarray]:
    import ROOT  # noqa: PLC0415

    f = ROOT.TFile.Open(str(ntuple))
    n = f.Get("events").GetEntries() if f and f.Get("events") else 0
    f.Close()
    if n == 0:
        return {}
    d = ROOT.RDataFrame("events", str(ntuple)).AsNumpy(columns)
    return {k: np.stack([np.asarray(x, dtype=np.float32) for x in v]) for k, v in d.items()}


def load_jets(ntuple: Path) -> tuple[np.ndarray, np.ndarray, np.ndarray] | None:
    """Both jets of every event: (tracks [2n, N_TRACKS, F], jets [2n, J], event_in_file [n])."""
    d = _read(ntuple, ["j1_trk", "j2_trk", "j1_jet", "j2_jet", "event_in_file"])
    if not d:
        return None
    nf, nj = len(TRACK_FEATURES), len(JET_FEATURES)
    trk = np.stack([d["j1_trk"], d["j2_trk"]], axis=1).reshape(-1, N_TRACKS, nf)
    jet = np.stack([d["j1_jet"], d["j2_jet"]], axis=1).reshape(-1, nj)
    return trk, jet, d["event_in_file"].astype(np.int64)


def transform(trk: np.ndarray, jet: np.ndarray) -> tuple[np.ndarray, np.ndarray, np.ndarray]:
    """Fixed transformations (same for every design) and the track mask."""
    nc = jet[:, JET_FEATURES.index("n_charged")]
    mask = (np.arange(N_TRACKS)[None, :] < np.minimum(nc, N_TRACKS)[:, None]).astype(np.float32)
    t = trk.copy()
    f = {n: i for i, n in enumerate(TRACK_FEATURES)}
    slog = lambda x, s: np.sign(x) * np.log1p(np.abs(x) / s)  # noqa: E731
    t[..., f["d0"]] = slog(t[..., f["d0"]], 0.01)        # mm, scale 10 um
    t[..., f["z0"]] = slog(t[..., f["z0"]], 0.01)
    for n in ("sigma_d0", "sigma_z0"):
        t[..., f[n]] = np.log(np.maximum(t[..., f[n]], 1e-6))
    for n in ("sip2d", "sip3d", "jetdist_sig"):
        t[..., f[n]] = slog(t[..., f[n]], 1.0)
    t *= mask[..., None]
    j = jet.copy()
    j[:, JET_FEATURES.index("e")] = np.log(np.maximum(j[:, JET_FEATURES.index("e")], 1e-3))
    j[:, JET_FEATURES.index("mass")] = np.log1p(np.maximum(j[:, JET_FEATURES.index("mass")], 0))
    return t.astype(np.float32), j.astype(np.float32), mask


# ----------------------------------------------------------------- model
def build_model():
    import torch  # noqa: PLC0415

    class DeepSets(torch.nn.Module):
        def __init__(self):
            super().__init__()
            nf, nj = len(TRACK_FEATURES), len(JET_FEATURES)
            layers, last = [], nf
            for w in HYPER["phi"]:
                layers += [torch.nn.Linear(last, w), torch.nn.ReLU()]
                last = w
            self.phi = torch.nn.Sequential(*layers[:-1])
            layers, last = [], HYPER["phi"][-1] + nj
            for w in HYPER["rho"]:
                layers += [torch.nn.Linear(last, w), torch.nn.ReLU()]
                last = w
            self.rho = torch.nn.Sequential(*layers, torch.nn.Linear(last, len(CLASSES)))

        def forward(self, trk, mask, jet):
            h = (self.phi(trk) * mask.unsqueeze(-1)).sum(1)
            return self.rho(torch.cat([h, jet], 1))

    return DeepSets()


def _setup_torch(seed: int):
    import torch  # noqa: PLC0415

    torch.manual_seed(seed)
    torch.set_num_threads(HYPER["threads"])
    torch.use_deterministic_algorithms(True)
    return torch


def train(trk: np.ndarray, jet: np.ndarray, labels: np.ndarray, seed: int) -> tuple[object, dict, dict]:
    """Train on (already transformed) jets; return (model, normalisation, history)."""
    torch = _setup_torch(seed)
    rng = np.random.default_rng(seed)
    trk, jet, mask = transform(trk, jet)
    # standardise with statistics of real tracks / all jets of the training set
    m = mask.astype(bool)
    norm = {
        "trk_mean": trk[m].mean(0), "trk_std": trk[m].std(0) + 1e-6,
        "jet_mean": jet.mean(0), "jet_std": jet.std(0) + 1e-6,
    }
    trk = (trk - norm["trk_mean"]) / norm["trk_std"] * mask[..., None]
    jet = (jet - norm["jet_mean"]) / norm["jet_std"]

    order = rng.permutation(len(labels))
    n_val = int(HYPER["validation_fraction"] * len(labels))
    val, tr = order[:n_val], order[n_val:]
    counts = np.bincount(labels[tr], minlength=len(CLASSES)).astype(np.float64)
    class_w = torch.tensor(len(tr) / (len(CLASSES) * np.maximum(counts, 1)), dtype=torch.float32)

    T, M, J, Y = (torch.from_numpy(a) for a in (trk, mask, jet, labels.astype(np.int64)))
    model = build_model()
    opt = torch.optim.Adam(model.parameters(), lr=HYPER["lr"])
    steps = HYPER["epochs"] * -(-len(tr) // HYPER["batch"])
    sched = torch.optim.lr_scheduler.CosineAnnealingLR(opt, T_max=steps, eta_min=0.0)
    loss_fn = torch.nn.CrossEntropyLoss(weight=class_w)
    history = {"train_loss": [], "val_loss": [], "val_accuracy": [], "seconds": []}
    start = time.monotonic()
    for epoch in range(HYPER["epochs"]):
        model.train()
        perm = tr[rng.permutation(len(tr))]
        total = 0.0
        for i in range(0, len(perm), HYPER["batch"]):
            b = torch.from_numpy(perm[i:i + HYPER["batch"]])
            opt.zero_grad()
            loss = loss_fn(model(T[b], M[b], J[b]), Y[b])
            loss.backward()
            opt.step()
            sched.step()
            total += loss.item() * len(b)
        model.eval()
        with torch.no_grad():
            vb = torch.from_numpy(val)
            out = model(T[vb], M[vb], J[vb])
            history["val_loss"].append(float(loss_fn(out, Y[vb])))
            history["val_accuracy"].append(float((out.argmax(1) == Y[vb]).float().mean()))
        history["train_loss"].append(total / len(tr))
        history["seconds"].append(time.monotonic() - start)
    history["class_counts"] = counts.tolist()
    return model, {k: v.tolist() for k, v in norm.items()}, history


def predict(model, norm: dict, trk: np.ndarray, jet: np.ndarray) -> np.ndarray:
    """Softmax scores [n_jets, len(CLASSES)]."""
    import torch  # noqa: PLC0415

    trk, jet, mask = transform(trk, jet)
    trk = (trk - np.asarray(norm["trk_mean"], np.float32)) / np.asarray(norm["trk_std"], np.float32) * mask[..., None]
    jet = (jet - np.asarray(norm["jet_mean"], np.float32)) / np.asarray(norm["jet_std"], np.float32)
    model.eval()
    out = []
    with torch.no_grad():
        for i in range(0, len(jet), 8192):
            s = slice(i, i + 8192)
            out.append(torch.softmax(model(torch.from_numpy(trk[s]), torch.from_numpy(mask[s]),
                                           torch.from_numpy(jet[s])), 1).numpy())
    return np.concatenate(out) if out else np.zeros((0, len(CLASSES)), np.float32)


# ----------------------------------------------------------------- per design
def train_and_apply(ntuple_files: list[Path], run_dir: Path, seed: int) -> list[Path]:
    """Train on this design's training parts and score all other ntuples.

    Writes run_dir/tagged/<sample>/<ntuple>.npz (per event: j1_<class>, j2_<class>),
    run_dir/tagged/model.pt and run_dir/tagged/training.json. With DETOPT_TAGGER=stock
    nothing is trained (the stock scores are in the ntuples) and the ntuples are returned.
    """
    if mode() == "stock":
        return list(ntuple_files)
    import torch  # noqa: PLC0415

    run_dir = Path(run_dir)
    out_dir = run_dir / "tagged"
    files = sorted(Path(f) for f in ntuple_files)
    key = {"version": TAGGER_VERSION, "seed": seed, "hyper": HYPER,
           "inputs": [[str(f), f.stat().st_size, f.stat().st_mtime_ns] for f in files]}
    info_path = out_dir / "training.json"
    if info_path.exists() and json.loads(info_path.read_text()).get("key") == key and \
            all(score_path(run_dir, f).exists() for f in files):
        return [score_path(run_dir, f) for f in files]

    offsets = segment_offsets(run_dir)
    loaded = {f: load_jets(f) for f in files}
    train_files, trks, jets, labels = [], [], [], []
    for f, d in loaded.items():
        sample = f.parent.name
        if d is None or sample not in TRAINING_SAMPLES or not any(f.name.endswith(f"_{ch}.root") for ch in TRAINING_CHANNELS):
            continue
        is_train = np.repeat(training_mask(sample, offsets[ntuple_key(f)] + d[2]), 2)  # both jets
        trks.append(d[0][is_train]); jets.append(d[1][is_train])
        labels.append(np.full(int(is_train.sum()), CLASSES.index(TRAINING_SAMPLES[sample]), np.int64))
        train_files.append(f)
    if not train_files:
        raise RuntimeError("no training ntuples found")
    trk, jet, lab = np.concatenate(trks), np.concatenate(jets), np.concatenate(labels)
    start = time.monotonic()
    model, norm, history = train(trk, jet, lab, seed)
    train_seconds = time.monotonic() - start

    out_dir.mkdir(parents=True, exist_ok=True)
    torch.save({"state_dict": model.state_dict(), "norm": norm, "hyper": HYPER,
                "classes": CLASSES, "version": TAGGER_VERSION}, out_dir / "model.pt")
    written, summed = [], {}
    for f, d in loaded.items():
        dest = score_path(run_dir, f)
        dest.parent.mkdir(parents=True, exist_ok=True)
        if d is None:
            np.savez(dest, **{f"j{k}_{c}": np.zeros(0, np.float32) for k in (1, 2) for c in CLASSES})
        else:
            s = predict(model, norm, d[0], d[1]).reshape(-1, 2, len(CLASSES))
            is_train = training_mask(f.parent.name, offsets[ntuple_key(f)] + d[2])
            if f in train_files:  # training events set the category edges (never analysed)
                summed.setdefault(TRAINING_SAMPLES[f.parent.name], []).append(s[is_train].sum(1))
            # training events get no scores (NaN): they must not be used downstream
            s[is_train] = np.nan
            np.savez(dest, **{f"j{k + 1}_{c}": s[:, k, i] for k in range(2) for i, c in enumerate(CLASSES)})
        written.append(dest)
    info_path.write_text(json.dumps({
        "key": key, "description": description(), "training_jets": int(len(lab)),
        "purity_edges": compute_purity_edges({k: np.concatenate(v) for k, v in summed.items()}),
        "purity_efficiencies": PURITY_EFFICIENCIES,
        "training_files": [str(f) for f in train_files], "train_seconds": train_seconds,
        "history": history,
    }, indent=2))
    return written


# ----------------------------------------------------------------- category edges
def compute_purity_edges(summed: dict[str, np.ndarray]) -> dict[str, list[float]]:
    """Purity edges per category flavour from summed scores K [n_events, len(CLASSES)]
    of true-flavour events (keys: class labels). Flavours with too few events are left
    out (analysis.PURITY_EDGES is used for them)."""
    edges = {}
    for flavour, (f_low, f_high) in PURITY_EFFICIENCIES.items():
        k = np.asarray(summed.get(flavour, np.zeros((0, len(CLASSES)))))
        if len(k) == 0:
            continue
        led = k[k.argmax(1) == CLASSES.index(flavour), CLASSES.index(flavour)]
        if len(led) < MIN_EVENTS_FOR_EDGES:
            continue
        edges[flavour] = [float(np.quantile(led, f_low)), float(np.quantile(led, 1 - f_high))]
    return edges


def purity_edges(run_dir: Path) -> dict[str, list[float]]:
    """The edges stored with this design's tagger (tagged/training.json)."""
    info = Path(run_dir) / "tagged" / "training.json"
    return json.loads(info.read_text()).get("purity_edges", {}) if info.exists() else {}


# ----------------------------------------------------------------- performance
def roc(sig_scores: np.ndarray, bkg_scores: np.ndarray, n_points: int = 200) -> tuple[np.ndarray, np.ndarray]:
    """(signal efficiency, background efficiency) for cuts on a discriminant (higher = signal-like)."""
    cuts = np.quantile(np.concatenate([sig_scores, bkg_scores]), np.linspace(0, 1, n_points))
    eff_s = np.array([(sig_scores > c).mean() for c in cuts])
    eff_b = np.array([(bkg_scores > c).mean() for c in cuts])
    return eff_s, eff_b


def mistag_at(eff_s: np.ndarray, eff_b: np.ndarray, working_point: float) -> float:
    """Background efficiency at a given signal efficiency (linear interpolation)."""
    order = np.argsort(eff_s)
    return float(np.interp(working_point, eff_s[order], eff_b[order]))
