"""Generator-level events -> Delphes fast simulation -> EDM4hep files.

Every design point reads the same generator-level events, produced once by
detopt/generate.py (see that module and detopt/samples.py). Only the Delphes
card changes between designs; the Delphes random seed of each job depends on
(seed, sample, part) only, so design points also share their smearing seeds.

Common random numbers. Plain Delphes draws all random numbers of a job from one
stream, and its track smearing draws one per layer a track crosses: a design that
changes which layers some track crosses (the innermost-layer radius does, since the
layer length is fixed) shifts every later draw, and the two designs then smear the
same events independently. So every job runs with the detopt Delphes plugin
(delphes/DetoptCRN.h, built by delphes/build.sh into $DETOPT_DELPHES_PLUGIN), and
crn_card() makes two edits to the design card: gRandom is reseeded at the start of
each event, and the track smearing (TrackCovarianceCRN) reseeds per track, from
(job seed, absolute event index in the input file, track index). A design change
then only alters the random numbers of the tracks it affects. SIMULATION_VERSION
records this; results made without it are not reused.

Layout under the run directory:

    sim/manifest.json                        what was run, cross-sections, inputs
    sim/<sample>/part_NNN.edm4hep.root       Delphes output, one per input file
    sim/<sample>/part_NNN.tcl                card used (crn_card(design card) + MaxEvents, seeds)
    sim/<sample>/part_NNN.log
    sim/<sample>/part_NNN.done               job spec; a part is skipped when it matches

``n_events`` is the number of events per sample. Inputs are consumed in the
order of the generator manifest, so a smaller run is a prefix of a larger one.
Runs inside the Key4hep container.
"""

from __future__ import annotations

import hashlib
import json
import os
import re
import subprocess
import threading
import zlib
from concurrent.futures import ThreadPoolExecutor
from dataclasses import asdict, dataclass
from pathlib import Path

from . import _rootutil, generate
from . import samples as samples_module
from .samples import Sample

OUTPUT_CONFIG = generate.OUTPUT_CONFIG
# EDM4hep output configuration per collider (the collection names of its Delphes card).
OUTPUT_CONFIGS = {"fcc-ee": OUTPUT_CONFIG, "muon-collider": generate.CARDS / "edm4hep_output_config_maia.tcl"}


def output_config(sample_name: str) -> Path:
    return OUTPUT_CONFIGS[samples_module.BY_NAME[sample_name].collider]

# 1: plain Delphes random stream. 2: common random numbers (crn_card, detopt plugin).
SIMULATION_VERSION = 2
PLUGIN_SOURCES = Path(__file__).resolve().parent.parent / "delphes"
PLUGIN_FILES = ("DetoptCRN.h", "DetoptCRN.cc", "LinkDef.h")


def plugin_library() -> Path:
    """The built detopt Delphes plugin; refuses a missing or stale build."""
    d = Path(os.environ.get("DETOPT_DELPHES_PLUGIN", ""))
    lib = d / "libDetoptDelphes.so"
    want = {f: hashlib.md5((PLUGIN_SOURCES / f).read_bytes()).hexdigest() for f in PLUGIN_FILES}
    built = {}
    if (d / "sources.md5").exists():
        for line in (d / "sources.md5").read_text().splitlines():
            md5, name = line.split()
            built[name] = md5
    if not lib.exists() or built != want:
        raise RuntimeError(f"Delphes plugin missing or out of date in '{d}'. Build it with\n"
                           "  ./run.sh bash delphes/build.sh")
    return lib


def crn_card(card_text: str) -> str:
    """The design card with the common-random-number modules (see the module docstring)."""
    # DetoptReseedEvent goes first in the execution path, with the first module's indent
    # (IDEA: "\n\n  TruthVertexFinder"; MAIA: "\n    ParticlePropagator").
    first = re.findall(r"set ExecutionPath \{\n(\n?)([ \t]+)(\w+)", card_text)
    if len(first) != 1:
        raise RuntimeError("crn_card: expected exactly one 'set ExecutionPath {' in the card")
    blank, indent, module = first[0]
    edits = [
        (f"set ExecutionPath {{\n{blank}{indent}{module}",
         f"set ExecutionPath {{\n{blank}{indent}DetoptReseedEvent\n{indent}{module}"),
        ("module TrackCovariance TrackSmearing {\n\n    set InputArray TrackMergerPre/tracks\n",
         "module TrackCovarianceCRN TrackSmearing {\n\n    set CRNInputArray TrackMergerPre/tracks\n"
         "    set InputArray TrackSmearing/onetrack\n"),
    ]
    for old, new in edits:
        if card_text.count(old) != 1:
            raise RuntimeError(f"crn_card: expected exactly one {old!r} in the card")
        card_text = card_text.replace(old, new)
    return card_text + "\n# detopt common random numbers: reseed gRandom per event\n" \
        "module DetoptReseed DetoptReseedEvent {\n  set Tag -1\n}\n"


@dataclass(frozen=True)
class Job:
    sample: str
    source: str
    part: int
    input: str
    events: int
    delphes_seed: int
    card_md5: str
    simulation_version: int = SIMULATION_VERSION


def delphes_seed(seed: int, sample: str, part: int) -> int:
    """Delphes RandomSeed for one job: same for every design, distinct per job."""
    return (seed * 1_000_003 + zlib.crc32(f"{sample}:{part}".encode())) % 2_147_483_646 + 1


def default_workers() -> int:
    if "DETOPT_WORKERS" in os.environ:
        return int(os.environ["DETOPT_WORKERS"])
    if "SLURM_CPUS_PER_TASK" in os.environ:
        return int(os.environ["SLURM_CPUS_PER_TASK"])
    return min(4, os.cpu_count() or 1)  # login node


def plan(card: Path, n_events: int, seed: int, chosen: list[Sample],
         gen_dir: Path | None = None) -> tuple[list[Job], dict[str, dict]]:
    """Jobs to run, and the generator manifest of each sample."""
    card_md5 = hashlib.md5(card.read_bytes()).hexdigest()
    jobs, manifests = [], {}
    for sample in chosen:
        manifest = generate.load_manifest(sample, gen_dir)
        have = generate.available_events(manifest)
        wanted = n_events * sample.events_scale
        if have < wanted:
            # Central (stdhep) samples cannot be extended: EOS holds what it holds. Use all of
            # it; analysis.py weights each sample by the events it actually scored. Pythia8
            # samples are made locally, so a shortfall there means generation was not run.
            if sample.source != "stdhep" or have == 0:
                raise RuntimeError(
                    f"{sample.name}: {have} generator-level events, {wanted} needed. Run\n"
                    f"  ./run.sh python -m detopt.generate --events-per-sample {n_events}"
                )
            print(f"{sample.name}: only {have} events on EOS, using all of them "
                  f"instead of {wanted}", flush=True)
            wanted = have
        manifests[sample.name] = manifest
        sdir = generate.sample_dir(sample, gen_dir)
        remaining = wanted
        for part, inp in enumerate(manifest["inputs"]):
            if remaining == 0:
                break
            take = min(remaining, inp["events"])
            jobs.append(Job(sample.name, sample.source, part, str(sdir / inp["file"]), take,
                            delphes_seed(seed, sample.name, part), card_md5))
            remaining -= take
    return jobs, manifests


def _paths(sim_dir: Path, job: Job) -> dict[str, Path]:
    base = sim_dir / job.sample / f"part_{job.part:03d}"
    return {k: base.with_suffix(ext) for k, ext in
            (("out", ".edm4hep.root"), ("card", ".tcl"), ("log", ".log"), ("done", ".done"))}


_PROCESSED = re.compile(r"\*\* (\d+) events processed")
_SEGMENT_SEED_STEP = 7919


def _segment_paths(p: dict[str, Path], k: int) -> dict[str, Path]:
    """Files of segment k of a part (k = 0 uses the part's own names)."""
    if k == 0:
        return p
    stem = p["out"].name.split(".")[0]
    d = p["out"].parent
    return {"out": d / f"{stem}_s{k}.edm4hep.root", "card": d / f"{stem}_s{k}.tcl",
            "log": d / f"{stem}_s{k}.log", "input": d / f"{stem}_s{k}.input.root"}


def _delphes(src: str | Path, sp: dict[str, Path], card_text: str, n: int, seed: int,
             job_seed: int, first_event: int, config: Path = OUTPUT_CONFIG) -> int:
    """Run Delphes on n events of src; first_event is the index in the job's input
    file of the first event of src (the common random numbers are keyed on it)."""
    sp["card"].write_text(
        crn_card(card_text)
        + "\n# detopt/simulate.py: events and seeds of this job\n"
        + f"set MaxEvents {n}\nset RandomSeed {seed}\n"
        + f"set DetoptSeed {job_seed}\nset DetoptFirstEvent {first_event}\n"
    )
    sp["out"].unlink(missing_ok=True)
    env = dict(os.environ, LD_PRELOAD=":".join(filter(None, [str(plugin_library()), os.environ.get("LD_PRELOAD")])))
    with open(sp["log"], "w") as log:
        return subprocess.run(
            ["DelphesROOT_EDM4HEP", str(sp["card"]), str(config), str(sp["out"]), str(src)],
            stdout=log, stderr=subprocess.STDOUT, env=env,
        ).returncode


_MAX_PROBES = 200


def _find_bad_event(job: Job, first_candidate: int, card_text: str, sp: dict[str, Path]) -> int:
    """Index (within the part) of the first event from first_candidate on that crashes Delphes."""
    probe = {"out": sp["out"].with_suffix(".probe.root"), "card": sp["card"].with_suffix(".probe.tcl"),
             "log": sp["log"].with_suffix(".probe.log")}
    probe_input = sp["out"].with_suffix(".probe.input.root")
    try:
        for idx in range(first_candidate, min(job.events, first_candidate + _MAX_PROBES)):
            _rootutil.run("slice", job.input, probe_input, idx, 1)
            if _delphes(probe_input, probe, card_text, 1, job.delphes_seed, job.delphes_seed, idx, output_config(job.sample)) != 0:
                if "CovSmear" not in probe["log"].read_text(errors="replace"):
                    raise RuntimeError(f"Delphes failed on event {idx} of {job.input}; see {probe['log']}")
                return idx
    finally:
        for f in (*probe.values(), probe_input):
            f.unlink(missing_ok=True)
    raise RuntimeError(f"{job.sample} part {job.part}: Delphes crashed but no single event from "
                       f"{first_candidate} on reproduces it")


def _run_job(job: Job, card_text: str, sim_dir: Path) -> tuple[list[dict], list[int]]:
    """Simulate one part; return its segments and the dropped event indices.

    Delphes (TrkUtil::CovSmear) aborts on rare tracks whose covariance matrix
    has negative diagonal elements, about once per 250k events. The crash is a
    property of the event (it happens alone and with any seed), but the event
    count Delphes printed before aborting can lag behind. So the bad event is
    located exactly by simulating single events from that count onwards; the
    events before it are simulated again as one segment (MaxEvents stops
    before it), the bad event is dropped and recorded, and the rest of the part
    becomes a new segment with a derived seed.
    """
    p = _paths(sim_dir, job)
    p["out"].parent.mkdir(parents=True, exist_ok=True)
    if p["done"].exists():
        saved = json.loads(p["done"].read_text())
        if saved.get("job") == asdict(job) and all(Path(s["output"]).exists() for s in saved["segments"]):
            return saved["segments"], saved["dropped"]
    p["done"].unlink(missing_ok=True)
    if job.input.endswith(".stdhep.gz"):
        raise RuntimeError(f"{job.input}: stdhep inputs are no longer supported; "
                           "rerun detopt.generate to convert them to ROOT chunks")

    segments, dropped = [], []
    start, k = 0, 0
    while start < job.events:
        sp = _segment_paths(p, k)
        n = job.events - start
        seed = job.delphes_seed + _SEGMENT_SEED_STEP * k
        src = job.input
        if start > 0:
            _rootutil.run("slice", job.input, sp["input"], start, n)
            src = sp["input"]
        rc = _delphes(src, sp, card_text, n, seed, job.delphes_seed, start, output_config(job.sample))
        if rc == 0:
            segments.append({"output": str(sp["out"]), "first": start, "events": n, "delphes_seed": seed})
            break
        text = sp["log"].read_text(errors="replace")
        if "CovSmear" not in text:
            raise RuntimeError(f"Delphes failed for {job.sample} part {job.part}; see {sp['log']}")
        bad = _find_bad_event(job, start + max((int(x) for x in _PROCESSED.findall(text)), default=0),
                              card_text, sp)
        good = bad - start
        if good > 0:
            if _delphes(src, sp, card_text, good, seed, job.delphes_seed, start, output_config(job.sample)) != 0:
                raise RuntimeError(f"Delphes failed again for {job.sample} part {job.part} "
                                   f"before event {bad}; see {sp['log']}")
            segments.append({"output": str(sp["out"]), "first": start, "events": good, "delphes_seed": seed})
        else:
            sp["out"].unlink(missing_ok=True)
        dropped.append(bad)
        start = bad + 1
        k += 1
    for j in range(k + 1):
        _segment_paths(p, j).get("input", Path("/nonexistent")).unlink(missing_ok=True)
    return segments, dropped


def simulate(card: Path, run_dir: Path, n_events: int, seed: int,
             sample_names: list[str] | None = None, workers: int | None = None,
             gen_dir: Path | None = None, collider: str = "fcc-ee") -> list[Path]:
    """Run Delphes with this card on the signal and background samples.

    Returns the EDM4hep files written under run_dir / "sim"; sim/manifest.json
    has, per sample, the effective cross-section and the events simulated
    (n_events minus the rare events Delphes cannot process, which are listed).
    """
    chosen = samples_module.get(sample_names, collider)
    plugin = plugin_library()  # fail before starting any job
    jobs, manifests = plan(card, n_events, seed, chosen, gen_dir)
    sim_dir = run_dir / "sim"
    card_text = card.read_text()

    errors: list[str] = []
    lock = threading.Lock()

    def run(job: Job):
        try:
            return _run_job(job, card_text, sim_dir)
        except Exception as exc:  # collect all failures, report together
            with lock:
                errors.append(str(exc))
            return None

    with ThreadPoolExecutor(max_workers=workers or default_workers()) as pool:
        results = list(pool.map(run, jobs))

    # Check every finished part in the main thread (ROOT must not run in worker
    # threads) and mark it done, also when other parts failed, so a rerun resumes.
    for job, res in zip(jobs, results):
        if res is None:
            continue
        p = _paths(sim_dir, job)
        segments, dropped = res
        marker = json.dumps({"job": asdict(job), "segments": segments, "dropped": dropped}, indent=2)
        if p["done"].exists() and p["done"].read_text() == marker:
            continue
        for seg in segments:
            written = _rootutil.entries(seg["output"], "events")
            if written != seg["events"]:
                raise RuntimeError(f"{job.sample} part {job.part}: {written} events written in "
                                   f"{seg['output']}, {seg['events']} expected")
        p["done"].write_text(marker)
    if errors:
        raise RuntimeError("simulation failed:\n" + "\n".join(errors))

    summary = {
        "card": str(card),
        "card_md5": jobs[0].card_md5 if jobs else None,
        "events_per_sample": n_events,
        "seed": seed,
        "simulation_version": SIMULATION_VERSION,
        "delphes_plugin_md5": hashlib.md5(plugin.read_bytes()).hexdigest(),
        "key4hep_release": os.environ.get("KEY4HEP_RELEASE", "unknown"),
        "samples": {},
    }
    outputs: list[Path] = []
    for sample in chosen:
        m = manifests[sample.name]
        parts = []
        for job, (segments, dropped) in zip(jobs, results):
            if job.sample != sample.name:
                continue
            outputs += [Path(s["output"]) for s in segments]
            parts.append({
                "input": job.input,
                "input_checksum_or_seed": next(
                    (i.get("adler32") or i.get("seed")) for i in m["inputs"] if job.input.endswith(i["file"])
                ),
                "events": sum(s["events"] for s in segments),
                "dropped_events": dropped,
                "segments": [dict(s, output=str(Path(s["output"]).relative_to(run_dir))) for s in segments],
            })
        summary["samples"][sample.name] = {
            "role": sample.role,
            "source": sample.source,
            "note": sample.note,
            "cross_section_pb": sample.cross_section_pb,
            "filter_efficiency": m["filter_efficiency"],
            "effective_cross_section_pb": m["effective_cross_section_pb"],
            "events": sum(pt["events"] for pt in parts),
            "dropped_events": sum(len(pt["dropped_events"]) for pt in parts),
            "parts": parts,
        }
    (sim_dir / "manifest.json").write_text(json.dumps(summary, indent=2))
    return outputs
