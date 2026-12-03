#!/usr/bin/env python3
"""Five-layer vertex barrel optimisation with difftracker: sensitivities and trade-off fronts.

    python scripts/difftracker_optimise.py --list          # the tasks
    python scripts/difftracker_optimise.py --workers 120   # run them (one core each)
    python scripts/difftracker_optimise.py --only area_0.02_charm --workers 1

Objective: difftracker.vertex (J = log geometric-mean impact-parameter resolution over a
fixed sample of 256 tracks from $DETOPT_RUNS/_difftracker/track_spectrum.json; charm-hadron
decay products by default, all tracks as a cross-check). Tasks:

- sensitivity_<tracks>: per-layer elasticities of J, sigma_d0 and sigma_z0 at the baseline;
- area_<lam>_<tracks>: radii free (technology at the baseline), cost lam * ln(area / area0);
- effortup_<lam>_<tracks>: material and resolution free (radii at the baseline), each only
  better than the baseline, cost lam * sum ln(baseline / value) (upgrades only);
- fullup_<lam_area>_<lam_effort>_charm: everything free (material and resolution only
  better than the baseline), both costs;
- thinfilm_scan_charm: thin-film sensors (difftracker.vertex.THIN_FILM, projected values) in
  some layers at the baseline radii, J against their material and resolution;
- thinfilm_<layers>_<lam>_charm: those layers thin film (1 % X0, 10 um, area cost 0.01 of
  silicon), radii free with the area cost (compare area_<lam>_charm).

Each task writes $DETOPT_RUNS/_difftracker/optimise/<task>.json and is skipped if that file
exists. (The first run, 2026-12-03, let material and resolution also get worse than the
baseline, which earned effort credit for other layers; those effort_/full_ results are kept in
optimise/symmetric_effort/ for the record.) Workers are separate processes pinned to one core each, single-threaded. A task
takes 2-15 min of one core; the whole set needs a CPU node (slurm/difftracker_optimise.sh).
"""
import argparse
import json
import multiprocessing as mp
import os
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parents[1]
RUNS = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))
OUT = RUNS / "_difftracker" / "optimise"
SPECTRUM = RUNS / "_difftracker" / "track_spectrum.json"
N_TRACKS = 256

LAM_AREA = (0.0, 0.002, 0.005, 0.01, 0.02, 0.05, 0.1, 0.2)
LAM_EFFORT = (0.005, 0.01, 0.02, 0.03, 0.05, 0.08, 0.12, 0.2)
FULL_LAM_AREA = (0.005, 0.02, 0.05)
FULL_LAM_EFFORT = (0.01, 0.02, 0.05, 0.1)
THIN_FILM_OPT = ("outer", "all")
THIN_FILM_LAM = (0.005, 0.02, 0.05)
THIN_FILM_SCAN_MATERIAL = (0.075, 0.1, 0.15, 0.2, 0.3, 0.5, 0.75, 1.0, 1.5, 2.0)
THIN_FILM_SCAN_RESOLUTION = (3.0, 5.0, 10.0)


def tasks():
    out = [{"name": f"sensitivity_{t}", "kind": "sensitivity", "tracks": t} for t in ("charm", "all")]
    for t in ("charm", "all"):
        out += [{"name": f"area_{lam:g}_{t}", "kind": "optimise", "free": ["radius"], "lam_area": lam,
                 "lam_effort": 0.0, "tracks": t} for lam in LAM_AREA]
        out += [{"name": f"effortup_{lam:g}_{t}", "kind": "optimise", "free": ["material", "resolution"],
                 "lam_area": 0.0, "lam_effort": lam, "tracks": t} for lam in LAM_EFFORT]
    out += [{"name": f"fullup_{la:g}_{le:g}_charm", "kind": "optimise", "free": ["radius", "material", "resolution"],
             "lam_area": la, "lam_effort": le, "tracks": "charm"} for la in FULL_LAM_AREA for le in FULL_LAM_EFFORT]
    out.append({"name": "thinfilm_scan_charm", "kind": "thinfilm_scan", "tracks": "charm"})
    out += [{"name": f"thinfilm_{w}_{lam:g}_charm", "kind": "optimise", "free": ["radius"], "lam_area": lam,
             "lam_effort": 0.0, "tracks": "charm", "thin_film": w} for w in THIN_FILM_OPT for lam in THIN_FILM_LAM]
    return out


def _init_worker(cores, counter):
    with counter.get_lock():
        core = cores[counter.value % len(cores)]
        counter.value += 1
    os.sched_setaffinity(0, {core})


def run(task, n_random=3, maxiter=200):
    sys.path.insert(0, str(HERE))
    import jax
    import jax.numpy as jnp
    import numpy as np

    from difftracker import vertex

    dest = OUT / f"{task['name']}.json"
    if dest.exists():
        return task["name"], "exists", 0.0
    t0 = time.time()
    layout = vertex.baseline_layout()
    tracks = tuple(a[:N_TRACKS] for a in vertex.load_tracks(SPECTRUM, task["tracks"]))
    metrics = vertex.make_metrics(layout, tracks)
    result = dict(task)
    if task["kind"] == "sensitivity":
        r, x, s = (jnp.asarray(v) for v in vertex.baseline_values())
        result["baseline"] = {k: float(v) for k, v in jax.jit(metrics)(r, x, s).items()}
        for q in ("J", "gm_d0_um", "gm_z0_um"):
            f = (lambda q: lambda r, x, s: jnp.log(metrics(r, x, s)[q]) if q != "J" else metrics(r, x, s)["J"])(q)
            g = jax.jit(jax.grad(f, argnums=(0, 1, 2)))(r, x, s)
            result[f"elasticity_{q}"] = {name: (np.asarray(gv) * np.asarray(v)).tolist()
                                         for name, gv, v in zip(("radius", "material", "resolution"), g, (r, x, s))}
    elif task["kind"] == "thinfilm_scan":
        f = jax.jit(metrics)
        r, x, s = (jnp.asarray(v) for v in vertex.baseline_values())
        result["baseline"] = {k: float(v) for k, v in f(r, x, s).items()}
        result["thin_film"] = vertex.THIN_FILM
        result["material_pct"], result["resolution_um"] = THIN_FILM_SCAN_MATERIAL, THIN_FILM_SCAN_RESOLUTION
        result["scan"] = {}
        for w, layers in vertex.THIN_FILM_LAYERS.items():
            rows = []
            for res_um in THIN_FILM_SCAN_RESOLUTION:
                row = []
                for mat in THIN_FILM_SCAN_MATERIAL:
                    r, x, s, _ = vertex.thin_film_values(layers, mat, res_um)
                    row.append({k: float(v) for k, v in f(jnp.asarray(r), jnp.asarray(x), jnp.asarray(s)).items()})
                rows.append(row)
            result["scan"][w] = {"layers": list(layers), "metrics": rows}
    else:
        kw = {}
        if task.get("thin_film"):
            r, x, s, w = vertex.thin_film_values(vertex.THIN_FILM_LAYERS[task["thin_film"]])
            kw = {"fixed": (r, x, s), "area_weight": tuple(w)}
        prob = vertex.default_problem(free=task["free"], lam_area=task["lam_area"], lam_effort=task["lam_effort"], **kw)
        result.update(vertex.optimise(metrics, prob, layout=layout, n_random=n_random, maxiter=maxiter))
    result["n_tracks"] = N_TRACKS
    result["seconds"] = time.time() - t0
    OUT.mkdir(parents=True, exist_ok=True)
    tmp = dest.with_suffix(".tmp")
    tmp.write_text(json.dumps(result, indent=1))
    tmp.rename(dest)
    return task["name"], "done", result["seconds"]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--list", action="store_true")
    ap.add_argument("--only", default="", help="comma-separated task names")
    ap.add_argument("--workers", type=int, default=1)
    ap.add_argument("--n-random", type=int, default=3)
    ap.add_argument("--maxiter", type=int, default=200)
    a = ap.parse_args()
    todo = tasks()
    if a.only:
        names = set(a.only.split(","))
        todo = [t for t in todo if t["name"] in names]
    if a.list:
        for t in todo:
            print(t["name"], "(done)" if (OUT / f"{t['name']}.json").exists() else "")
        print(len(todo), "tasks")
        return
    # one thread per worker: XLA's own thread pool ignores OMP_NUM_THREADS
    os.environ.update({"OMP_NUM_THREADS": "1", "OPENBLAS_NUM_THREADS": "1", "MKL_NUM_THREADS": "1",
                       "XLA_FLAGS": "--xla_cpu_multi_thread_eigen=false intra_op_parallelism_threads=1"})
    cores = sorted(os.sched_getaffinity(0))
    ctx = mp.get_context("spawn")
    counter = ctx.Value("i", 0)
    with ctx.Pool(min(a.workers, len(todo), len(cores)), initializer=_init_worker, initargs=(cores, counter)) as pool:
        jobs = [pool.apply_async(run, (t, a.n_random, a.maxiter)) for t in todo]
        for j in jobs:
            name, status, sec = j.get()
            print(f"{name}: {status} ({sec / 60:.1f} min)", flush=True)


if __name__ == "__main__":
    main()
