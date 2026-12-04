"""Small ROOT helpers.

ROOT (cppyy) must not be used from Python worker threads, so code that runs in
threads calls these through ``run(...)``, which starts a separate process.
Code in the main thread may call the functions directly.

    python -m detopt._rootutil entries FILE TREE
    python -m detopt._rootutil filter SRC DST BOSON
    python -m detopt._rootutil filter_higgs SRC DST THETA_MIN_DEG THETA_MAX_DEG
    python -m detopt._rootutil split SRC DST_PREFIX CHUNK
    python -m detopt._rootutil slice SRC DST FIRST N
"""

from __future__ import annotations

import json
import subprocess
import sys
from pathlib import Path

# C++ decision for the generation filter (see samples.Sample.filter_boson):
# exactly one boson with this |PDG id| decays to quarks (d u s c b) and exactly
# one to leptons or neutrinos (e mu tau and their neutrinos). Only the last
# copy of each boson in the event record is looked at.
FILTER_CPP = r"""
bool detopt_boson_filter(const ROOT::RVec<int>& pid, const ROOT::RVec<int>& d1,
                         const ROOT::RVec<int>& d2, int boson) {
  int nHad = 0, nLep = 0;
  const int n = pid.size();
  for (int i = 0; i < n; ++i) {
    if (std::abs(pid[i]) != boson || d1[i] < 0) continue;
    int kind = 0; bool last = true, any = false;
    for (int j = d1[i]; j <= std::max(d1[i], d2[i]) && j < n; ++j) {
      if (j < 0) continue;
      const int a = std::abs(pid[j]); any = true;
      if (a == boson) { last = false; break; }
      if (a >= 1 && a <= 5) kind = 1;
      else if (a >= 11 && a <= 16 && kind == 0) kind = 2;
    }
    if (!last || !any || kind == 0) continue;
    if (kind == 1) ++nHad; else ++nLep;
  }
  return nHad == 1 && nLep == 1;
}
"""


# Missing-momentum filter (see samples.MISSING_FILTER): the visible system is the
# sum of stable (status 1), non-neutrino particles with |cos theta| < cos_acc.
MISSING_CPP = r"""
struct DetoptTruthVis { float mrec = 0.f; float cos_theta = 1.f; };
DetoptTruthVis detopt_truth_visible(const ROOT::RVec<int>& pid, const ROOT::RVec<int>& status,
                                    const ROOT::RVec<float>& px, const ROOT::RVec<float>& py,
                                    const ROOT::RVec<float>& pz, const ROOT::RVec<float>& e,
                                    double sqrts, double cos_acc) {
  double E = 0, X = 0, Y = 0, Z = 0;
  for (size_t i = 0; i < pid.size(); ++i) {
    if (status[i] != 1) continue;
    const int a = std::abs(pid[i]);
    if (a == 12 || a == 14 || a == 16) continue;
    const double p = std::sqrt(px[i] * px[i] + py[i] * py[i] + pz[i] * pz[i]);
    if (p <= 0 || std::abs(pz[i] / p) >= cos_acc) continue;
    E += e[i]; X += px[i]; Y += py[i]; Z += pz[i];
  }
  DetoptTruthVis r;
  const double p2 = X * X + Y * Y + Z * Z, m2 = (sqrts - E) * (sqrts - E) - p2;
  r.mrec = m2 > 0 ? std::sqrt(m2) : -std::sqrt(-m2);
  r.cos_theta = p2 > 0 ? Z / std::sqrt(p2) : 1.f;
  return r;
}
"""


def entries(path: str | Path, tree: str) -> int:
    import ROOT  # noqa: PLC0415  (only available in the container)

    f = ROOT.TFile.Open(str(path))
    if not f or f.IsZombie():
        raise RuntimeError(f"cannot open {path}")
    t = f.Get(tree)
    n = int(t.GetEntries()) if t else 0
    f.Close()
    return n


def filter_chunk(src: str | Path, dst: str | Path, boson: int) -> int:
    """Copy the events of a Delphes generator tree that pass the filter; return how many."""
    import ROOT  # noqa: PLC0415

    ROOT.gInterpreter.Declare(FILTER_CPP)
    passing = ROOT.RDataFrame("Delphes", str(src)).Filter(
        f"detopt_boson_filter(Particle.PID, Particle.D1, Particle.D2, {int(boson)})"
    ).Take["ULong64_t"]("rdfentry_").GetValue()
    fin = ROOT.TFile.Open(str(src))
    tree = fin.Get("Delphes")
    keep = ROOT.TEntryList("keep", "keep", tree)
    for i in passing:
        keep.Enter(int(i))
    n_kept = int(keep.GetN())  # read before fin.Close(): the file owns the entry list
    tree.SetEntryList(keep)
    fout = ROOT.TFile(str(dst), "RECREATE")
    tree.CopyTree("").Write()
    fout.Close()
    fin.Close()
    return n_kept


def filter_missing_chunk(src: str | Path, dst: str | Path, cos_acc: float, mrec_min: float,
                         cos_max: float) -> int:
    """Copy the events of a Delphes generator tree that pass the missing-momentum filter."""
    import ROOT  # noqa: PLC0415

    ROOT.gInterpreter.Declare(MISSING_CPP)
    passing = ROOT.RDataFrame("Delphes", str(src)).Define(
        "tv", f"detopt_truth_visible(Particle.PID, Particle.Status, Particle.Px, Particle.Py, Particle.Pz, "
              f"Particle.E, 240., {cos_acc})"
    ).Filter(f"tv.mrec > {mrec_min} && std::abs(tv.cos_theta) < {cos_max}").Take["ULong64_t"]("rdfentry_").GetValue()
    fin = ROOT.TFile.Open(str(src))
    tree = fin.Get("Delphes")
    keep = ROOT.TEntryList("keep", "keep", tree)
    for i in passing:
        keep.Enter(int(i))
    n_kept = int(keep.GetN())
    tree.SetEntryList(keep)
    fout = ROOT.TFile(str(dst), "RECREATE")
    tree.CopyTree("").Write()
    fout.Close()
    fin.Close()
    return n_kept


# C++ decision for the Higgs acceptance filter (samples.Sample.filter_higgs): the decay
# products of the last copy of the Higgs boson (PDG 25) all have a polar angle in
# [theta_min, theta_max] degrees. Events without a Higgs boson fail.
HIGGS_CPP = r"""
bool detopt_higgs_in_acceptance(const ROOT::VecOps::RVec<int>& pid, const ROOT::VecOps::RVec<int>& d1,
                                const ROOT::VecOps::RVec<int>& d2, const ROOT::VecOps::RVec<float>& px,
                                const ROOT::VecOps::RVec<float>& py, const ROOT::VecOps::RVec<float>& pz,
                                double theta_min_deg, double theta_max_deg) {
  const int n = pid.size();
  for (int i = 0; i < n; ++i) {
    if (pid[i] != 25 || d1[i] < 0 || d1[i] >= n || pid[d1[i]] == 25) continue;
    const int last = (d2[i] >= d1[i] && d2[i] < n) ? d2[i] : d1[i];
    for (int j = d1[i]; j <= last; ++j) {
      const double th = std::atan2(std::hypot(px[j], py[j]), pz[j]) * 180. / M_PI;
      if (th < theta_min_deg || th > theta_max_deg) return false;
    }
    return true;
  }
  return false;
}
"""


def filter_higgs_chunk(src: str | Path, dst: str | Path, theta_min_deg: float, theta_max_deg: float) -> int:
    """Copy the events of a Delphes generator tree whose Higgs decay products are all in the
    polar-angle range (HIGGS_CPP)."""
    import ROOT  # noqa: PLC0415

    ROOT.gInterpreter.Declare(HIGGS_CPP)
    passing = ROOT.RDataFrame("Delphes", str(src)).Filter(
        f"detopt_higgs_in_acceptance(Particle.PID, Particle.D1, Particle.D2, Particle.Px, Particle.Py, "
        f"Particle.Pz, {theta_min_deg}, {theta_max_deg})"
    ).Take["ULong64_t"]("rdfentry_").GetValue()
    fin = ROOT.TFile.Open(str(src))
    tree = fin.Get("Delphes")
    keep = ROOT.TEntryList("keep", "keep", tree)
    for i in passing:
        keep.Enter(int(i))
    n_kept = int(keep.GetN())
    tree.SetEntryList(keep)
    fout = ROOT.TFile(str(dst), "RECREATE")
    tree.CopyTree("").Write()
    fout.Close()
    fin.Close()
    return n_kept


def split(src: str | Path, dst_prefix: str | Path, chunk: int) -> list[int]:
    """Split the Delphes tree of src into files <dst_prefix>_NNN.root of `chunk` entries."""
    import ROOT  # noqa: PLC0415

    fin = ROOT.TFile.Open(str(src))
    tree = fin.Get("Delphes")
    n = int(tree.GetEntries())
    counts = []
    for k, first in enumerate(range(0, n, chunk)):
        take = min(chunk, n - first)
        fout = ROOT.TFile(f"{dst_prefix}_{k:03d}.root", "RECREATE")
        tree.CopyTree("", "", take, first).Write()
        fout.Close()
        counts.append(take)
    fin.Close()
    return counts


def slice_tree(src: str | Path, dst: str | Path, first: int, n: int) -> int:
    """Copy entries [first, first + n) of the Delphes tree of src to dst."""
    import ROOT  # noqa: PLC0415

    fin = ROOT.TFile.Open(str(src))
    tree = fin.Get("Delphes")
    fout = ROOT.TFile(str(dst), "RECREATE")
    out = tree.CopyTree("", "", n, first)
    copied = int(out.GetEntries())
    out.Write()
    fout.Close()
    fin.Close()
    return copied


def run(*args: str):
    """Call this module in a separate process; return its JSON result."""
    result = subprocess.run(
        [sys.executable, "-m", "detopt._rootutil", *map(str, args)],
        capture_output=True, text=True, cwd=Path(__file__).resolve().parent.parent,
    )
    lines = [l for l in result.stdout.splitlines() if l.startswith("{")]
    if result.returncode != 0 or not lines:
        raise RuntimeError(f"_rootutil {' '.join(map(str, args))} failed:\n{result.stderr[-2000:]}")
    return json.loads(lines[-1])["result"]


if __name__ == "__main__":
    cmd, *rest = sys.argv[1:]
    if cmd == "entries":
        value = entries(rest[0], rest[1])
    elif cmd == "filter":
        value = filter_chunk(rest[0], rest[1], int(rest[2]))
    elif cmd == "filter_missing":
        value = filter_missing_chunk(rest[0], rest[1], float(rest[2]), float(rest[3]), float(rest[4]))
    elif cmd == "filter_higgs":
        value = filter_higgs_chunk(rest[0], rest[1], float(rest[2]), float(rest[3]))
    elif cmd == "slice":
        value = slice_tree(rest[0], rest[1], int(rest[2]), int(rest[3]))
    elif cmd == "split":
        value = split(rest[0], rest[1], int(rest[2]))
    else:
        raise SystemExit(f"unknown command {cmd}")
    print(json.dumps({"result": value}))
