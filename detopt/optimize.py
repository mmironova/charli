"""Multi-objective Bayesian optimisation of the three vertex-detector parameters, with a
grid as reference.

Objectives, all minimised: sigma_mu_hcc, and one "technology distance" per parameter,

    d_i = (baseline_i - x_i) / (baseline_i - aggressive_i),

0 at the baseline and 1 at the aggressive bound (AGGRESSIVE). The search box is
d in [0, 1]^3: moving a parameter the other way (larger radius, more material, worse
resolution) has distance 0 and can only make sigma_mu_hcc worse, so it can never be on
the Pareto front. No scalar cost penalty: the result is the Pareto front.

Bayesian optimisation (BoTorch): a Gaussian process for sigma_mu_hcc (in %) over d,
with fixed noise from the baseline seed repeats (scripts/scan.py); the distances are
known exactly and enter through the acquisition objective. Acquisition: qLogNEHVI
(noisy expected hypervolume improvement), BATCH_SIZE points per Slurm batch, the first
batch a Sobol sample. The baseline result is known to both campaigns.

Grid: GRID_DISTANCES = (0, 0.5, 1) in each distance, 3 x 3 x 3 = 27 designs (26 besides
the baseline), evaluated in a fixed shuffled order (for "best vs number of evaluations").

The baseline (seed 1) and its seed repeats (NOISE_SEEDS, for the GP noise) are run
separately at the campaign's event count (designs/baseline_seeds.txt); neither
campaign proposes the baseline.

State lives in the run directory ($DETOPT_RUNS/_optimize/<campaign>/batch_NNN.txt, the
evaluate_array.sh designs file of each batch) plus every design's result.json, so a
step can be repeated or resumed at any time. Slurm is not available in the container;
slurm/optimize.sh runs a step and submits the batch (and the next step) from the host:

    slurm/optimize.sh bo        # or grid
    ./run.sh python -m detopt.optimize status
    ./run.sh python -m detopt.optimize report   # -> $DETOPT_RUNS/_optimize/report.json
    (LCG python) scripts/optimize_plots.py      # plots from report.json
"""

from __future__ import annotations

import argparse
import json
import os
import sys
from pathlib import Path

import numpy as np

from .design import BASELINE, Design
from .evaluate import is_current, run_name, runs_root

PARAMS = ("inner_radius_mm", "material_x0_percent", "hit_resolution_um")
SHORT = {"inner_radius_mm": "radius", "material_x0_percent": "material", "hit_resolution_um": "resolution"}
# Aggressive bounds (distance 1). The baseline radius is the lower edge of design.BOUNDS,
# so radius moves go into design.EXTENDED_BOUNDS (CLD's 12.5 mm) and are "beyond baseline".
AGGRESSIVE = {"inner_radius_mm": 12.5, "material_x0_percent": 0.075, "hit_resolution_um": 2.0}
ROUND = {"inner_radius_mm": 2, "material_x0_percent": 3, "hit_resolution_um": 2}  # decimals of BO proposals

# Grid: these distances in each parameter (design_at rounds them like BO proposals).
GRID_DISTANCES = (0.0, 0.5, 1.0)
GRID_ORDER_SEED = 20261126

BATCH_SIZE = 8
BO_BUDGET = 24          # BO evaluations (the Sobol batch included), baseline not counted
BO_SEED = 7
NOISE_SEEDS = (1, 2, 3, 4, 5, 6)  # baseline repeats (designs/baseline_seeds.txt)
REF_DISTANCE = 1.1      # hypervolume reference point: distance 1.1 ...
REF_SIGMA_FACTOR = 1.1  # ... and 1.1 x the baseline sigma_mu_hcc
CAMPAIGNS = ("bo", "grid")


# ----------------------------------------------------------------------------- designs
def distances(design: Design) -> np.ndarray:
    return np.array([(getattr(BASELINE, p) - getattr(design, p)) / (getattr(BASELINE, p) - AGGRESSIVE[p])
                     for p in PARAMS])


def design_at(d) -> Design:
    """Design at distances d (rounded to ROUND decimals; d = 0 is exactly the baseline)."""
    values = {}
    for p, di in zip(PARAMS, np.asarray(d, dtype=float)):
        b = getattr(BASELINE, p)
        values[p] = b if di == 0 else round(b - float(di) * (b - AGGRESSIVE[p]), ROUND[p])
    return Design(**values)


def grid_designs() -> list[Design]:
    """The grid in its fixed evaluation order, without the baseline (run separately)."""
    pts = [design_at((a, b, c)) for a in GRID_DISTANCES for b in GRID_DISTANCES for c in GRID_DISTANCES]
    order = np.random.default_rng(GRID_ORDER_SEED).permutation(len(pts))
    return [pts[i] for i in order if pts[i] != BASELINE]


def design_line(d: Design) -> str:
    """evaluate_array.sh line (full precision so the card, and the cache, match exactly)."""
    cols = [repr(float(getattr(d, p))) for p in PARAMS]
    return " ".join(cols + (["beyond-baseline"] if d.beyond_baseline else []))


def parse_line(line: str) -> Design:
    return Design(*map(float, line.split()[:3]))


# ----------------------------------------------------------------------------- results
def n_events() -> int:
    return int(os.environ.get("DETOPT_N_EVENTS", 100000))


def result(design: Design, seed: int = 1, root: Path | None = None) -> dict | None:
    """result.json of a design if it matches this analysis (same checks as evaluate's cache)."""
    f = (root or runs_root()) / run_name(design, seed, n_events()) / "result.json"
    if not f.exists():
        return None
    r = json.loads(f.read_text())
    return r if is_current(r, n_events(), seed) else None


def noise_sigma(root: Path | None = None) -> tuple[float, int]:
    """Seed-to-seed standard deviation of sigma_mu_hcc [%] at the baseline, and the number of seeds."""
    vals = [r["sigma_mu_hcc"] for s in NOISE_SEEDS if (r := result(BASELINE, s, root)) is not None]
    if len(vals) < 3:
        raise RuntimeError(f"only {len(vals)} baseline seed results: run scripts/scan.py (seed repeats) first")
    return 100 * float(np.std(vals, ddof=1)), len(vals)


def campaign_dir(campaign: str, root: Path | None = None) -> Path:
    return (root or runs_root()) / "_optimize" / campaign


def batches(campaign: str, root: Path | None = None) -> list[list[Design]]:
    d = campaign_dir(campaign, root)
    return [[parse_line(x) for x in f.read_text().splitlines() if x.strip()]
            for f in sorted(d.glob("batch_*.txt"))]


def evaluations(campaign: str, root: Path | None = None) -> list[dict]:
    """Every design of a campaign in evaluation order: {design, d, sigma (%) or None}.

    Grid: the fixed grid order (designs with a result, e.g. from the 1D scan, count as
    evaluated). BO: batch order; a design submitted again after a failure counts once."""
    if campaign == "grid":
        order = grid_designs()
    else:
        order, seen = [], set()
        for b in batches(campaign, root):
            for des in b:
                if des not in seen:
                    seen.add(des)
                    order.append(des)
    out = []
    for des in order:
        r = result(des, 1, root)
        out.append({"design": des, "d": distances(des), "sigma": None if r is None else 100 * r["sigma_mu_hcc"]})
    return out


# ----------------------------------------------------------------------------- BO
# Acquisition effort: MC samples, restarts and raw samples of the optimiser. Lower values
# only for tests (the 4-objective hypervolume is computed in pure Python, ~1 min per point).
EFFORT = {"mc_samples": 128, "num_restarts": 10, "raw_samples": 256}


def _torch():
    import torch  # noqa: PLC0415

    # double precision is passed explicitly (never set globally: it would leak into the tagger)
    # one thread per allocated CPU; on a login node, PyTorch would otherwise start one per core
    torch.set_num_threads(int(os.environ.get("SLURM_CPUS_PER_TASK", 2)))
    return torch


def fit_gp(X: np.ndarray, sigma: np.ndarray, noise: float):
    """GP of sigma_mu_hcc [%] over d in [0,1]^3 with fixed noise variance noise**2."""
    torch = _torch()
    from botorch.fit import fit_gpytorch_mll  # noqa: PLC0415
    from botorch.models import SingleTaskGP  # noqa: PLC0415
    from botorch.models.transforms.outcome import Standardize  # noqa: PLC0415
    from gpytorch.mlls import ExactMarginalLogLikelihood  # noqa: PLC0415

    tx = torch.as_tensor(X, dtype=torch.float64)
    ty = torch.as_tensor(sigma, dtype=torch.float64).unsqueeze(-1)
    model = SingleTaskGP(tx, ty, train_Yvar=torch.full_like(ty, noise ** 2), outcome_transform=Standardize(m=1))
    fit_gpytorch_mll(ExactMarginalLogLikelihood(model.likelihood, model))
    return model


def ref_point_min(sigma_baseline: float) -> np.ndarray:
    """Hypervolume reference point in minimisation space (sigma [%], d_r, d_m, d_res)."""
    return np.array([REF_SIGMA_FACTOR * sigma_baseline] + [REF_DISTANCE] * 3)


def propose(X: np.ndarray, sigma: np.ndarray, noise: float, sigma_baseline: float, q: int,
            seed: int, pending: np.ndarray | None = None, effort: dict | None = None) -> np.ndarray:
    """q new points in d-space from qLogNEHVI on (-sigma, -d_r, -d_m, -d_res)."""
    torch = _torch()
    from botorch.acquisition.multi_objective.logei import qLogNoisyExpectedHypervolumeImprovement  # noqa: PLC0415
    from botorch.acquisition.multi_objective.objective import GenericMCMultiOutputObjective  # noqa: PLC0415
    from botorch.optim import optimize_acqf  # noqa: PLC0415
    from botorch.sampling import SobolQMCNormalSampler  # noqa: PLC0415

    effort = {**EFFORT, **(effort or {})}
    torch.manual_seed(seed)
    model = fit_gp(X, sigma, noise)
    # the model predicts sigma; the objective adds the known distances (BoTorch maximises)
    objective = GenericMCMultiOutputObjective(
        lambda samples, X=None: torch.cat([-samples, -X.expand(*samples.shape[:-1], X.shape[-1])], dim=-1))
    acq = qLogNoisyExpectedHypervolumeImprovement(
        model=model,
        ref_point=(-ref_point_min(sigma_baseline)).tolist(),
        X_baseline=torch.as_tensor(X, dtype=torch.float64),
        objective=objective,
        sampler=SobolQMCNormalSampler(torch.Size([effort["mc_samples"]]), seed=seed),
        prune_baseline=True,
        X_pending=None if pending is None or len(pending) == 0 else torch.as_tensor(pending, dtype=torch.float64),
    )
    bounds = torch.stack([torch.zeros(3, dtype=torch.float64), torch.ones(3, dtype=torch.float64)])
    cand, _ = optimize_acqf(acq, bounds=bounds, q=q, num_restarts=effort["num_restarts"],
                            raw_samples=effort["raw_samples"], sequential=True,
                            options={"seed": seed, "maxiter": 200})
    return cand.detach().numpy()


def sobol(q: int, seed: int) -> np.ndarray:
    from scipy.stats import qmc  # noqa: PLC0415

    return qmc.Sobol(3, scramble=True, seed=seed).random(q)


# ----------------------------------------------------------------------------- one step
def next_batch(campaign: str, root: Path | None = None, budget: int = BO_BUDGET,
               q: int = BATCH_SIZE, effort: dict | None = None) -> list[Design]:
    """Designs to submit next (empty when the campaign is finished). Call only when no
    batch of this campaign is running (slurm/optimize.sh checks)."""
    ev = evaluations(campaign, root)
    attempts = {}
    for b in batches(campaign, root):
        for des in b:
            attempts[des] = attempts.get(des, 0) + 1
    # designs without a result are submitted at most twice
    retry = [e["design"] for e in ev if e["sigma"] is None and attempts.get(e["design"], 0) < 2]
    if campaign == "grid":
        return retry

    done = [e for e in ev if e["sigma"] is not None]
    remaining = budget - len(ev)
    if remaining <= 0:
        return retry
    n_new = min(q - len(retry), remaining) if retry else min(q, remaining)
    if n_new <= 0:
        return retry
    batch_index = len(batches(campaign, root))
    if not done:  # first batch: Sobol
        new = sobol(n_new, BO_SEED + batch_index)
    else:
        base = result(BASELINE, 1, root)
        if base is None:
            raise RuntimeError("no baseline result")
        noise, _ = noise_sigma(root)
        X = np.vstack([np.zeros(3)] + [e["d"] for e in done])
        y = np.array([100 * base["sigma_mu_hcc"]] + [e["sigma"] for e in done])
        pending = np.array([distances(d) for d in retry]) if retry else None
        new = propose(X, y, noise, 100 * base["sigma_mu_hcc"], n_new, BO_SEED + batch_index, pending, effort)
    designs = []
    known = {e["design"] for e in ev} | {BASELINE}
    for d in new:
        des = design_at(np.clip(d, 0, 1))
        if des not in known and des not in designs:
            designs.append(des)
    return retry + designs


def write_batch(campaign: str, designs: list[Design], root: Path | None = None) -> Path:
    d = campaign_dir(campaign, root)
    d.mkdir(parents=True, exist_ok=True)
    path = d / f"batch_{len(list(d.glob('batch_*.txt'))):03d}.txt"
    path.write_text("".join(design_line(x) + "\n" for x in designs))
    return path


# ----------------------------------------------------------------------------- report
def non_dominated(Y: np.ndarray) -> np.ndarray:
    """Mask of Pareto-optimal rows of Y (all objectives minimised)."""
    keep = np.ones(len(Y), bool)
    for i in range(len(Y)):
        others = np.delete(Y, i, axis=0)
        keep[i] = not np.any(np.all(others <= Y[i], axis=1) & np.any(others < Y[i], axis=1))
    return keep


def hypervolume(Y: np.ndarray, ref: np.ndarray) -> float:
    """Hypervolume dominated by rows of Y (minimised) up to ref."""
    torch = _torch()
    from botorch.utils.multi_objective.hypervolume import Hypervolume  # noqa: PLC0415

    Y = Y[np.all(Y < ref, axis=1)]
    if len(Y) == 0:
        return 0.0
    front = Y[non_dominated(Y)]
    return float(Hypervolume(-torch.as_tensor(ref, dtype=torch.float64)).compute(-torch.as_tensor(front, dtype=torch.float64)))


def gains(model, n_samples: int = 2000, seed: int = 1) -> dict:
    """Precision bought per parameter, from joint GP posterior samples: the slope at the
    baseline (finite difference over d = 0..0.1) and the gain over the full range d = 0..1,
    in % of sigma_mu_hcc (absolute) per unit distance; positive = sigma_mu_hcc goes down."""
    torch = _torch()
    from botorch.sampling import SobolQMCNormalSampler  # noqa: PLC0415

    pts = [np.zeros(3)]
    for i in range(3):
        for h in (0.1, 1.0):
            e = np.zeros(3)
            e[i] = h
            pts.append(e)
    with torch.no_grad():
        post = model.posterior(torch.as_tensor(np.array(pts), dtype=torch.float64))
        s = SobolQMCNormalSampler(torch.Size([n_samples]), seed=seed)(post).squeeze(-1).numpy()
    out = {}
    for i, p in enumerate(PARAMS):
        slope = (s[:, 0] - s[:, 1 + 2 * i]) / 0.1
        full = s[:, 0] - s[:, 2 + 2 * i]
        out[p] = {"slope_at_baseline": float(slope.mean()), "slope_at_baseline_err": float(slope.std()),
                  "gain_full_range": float(full.mean()), "gain_full_range_err": float(full.std())}
    return out


def linear_gains(d: np.ndarray, sigma: np.ndarray, noise: float) -> dict:
    """Precision bought per parameter from a straight-line fit sigma = a - sum_i g_i d_i to
    all evaluated designs: g_i is the gain over the full range d = 0..1 (% of sigma_mu_hcc,
    absolute; positive = sigma_mu_hcc goes down). Every design constrains every slope, so
    with noisy points this is tighter than the GP (which can bend). Errors use the larger of
    the fit's residual spread and the baseline seed-to-seed noise."""
    X = np.column_stack([np.ones(len(d)), d])
    coef, *_ = np.linalg.lstsq(X, sigma, rcond=None)
    resid = float(np.sqrt(((sigma - X @ coef) ** 2).sum() / (len(sigma) - X.shape[1])))
    err = np.sqrt(np.diag(np.linalg.inv(X.T @ X))) * max(resid, noise)
    out = {p: {"gain_full_range": float(-coef[1 + i]), "gain_full_range_err": float(err[1 + i])}
           for i, p in enumerate(PARAMS)}
    out["residual_sd"] = resid
    return out


def report(root: Path | None = None) -> dict:
    base = result(BASELINE, 1, root)
    if base is None:
        raise RuntimeError("no baseline result")
    s0 = 100 * base["sigma_mu_hcc"]
    ref = ref_point_min(s0)
    noise, n_seeds = noise_sigma(root)
    seed_mean = 100 * float(np.mean([r["sigma_mu_hcc"] for k in NOISE_SEEDS if (r := result(BASELINE, k, root))]))
    out = {"n_events_per_sample": n_events(), "baseline_sigma": s0, "noise_sigma": noise, "noise_seeds": n_seeds,
           "baseline_seed_mean": seed_mean,
           "aggressive": AGGRESSIVE, "reference_point": ref.tolist(), "campaigns": {}}
    pooled = {}
    for c in CAMPAIGNS:
        ev = evaluations(c, root)
        rows, best, hv, Ys = [], [], [], []
        for e in ev:
            if e["sigma"] is not None:
                Ys.append(np.concatenate([[e["sigma"]], e["d"]]))
                pooled[e["design"]] = Ys[-1]
            rows.append({"design": e["design"].to_dict(), "run_name": e["design"].run_name,
                         "d": e["d"].tolist(), "sigma": e["sigma"]})
            best.append(min([y[0] for y in Ys], default=float("nan")))
            # the baseline is known to both campaigns
            hv.append(hypervolume(np.array(Ys + [np.array([s0, 0, 0, 0])]), ref))
        out["campaigns"][c] = {"evaluations": rows, "best_sigma": best, "hypervolume": hv,
                               "evaluated": sum(r["sigma"] is not None for r in rows), "requested": len(rows)}
    pooled[BASELINE] = np.array([s0, 0, 0, 0])
    designs = list(pooled)
    Y = np.array([pooled[d] for d in designs])
    front = non_dominated(Y)
    out["pareto_front"] = sorted(
        ({"design": d.to_dict(), "run_name": d.run_name, "sigma": float(y[0]), "d": y[1:].tolist(),
          "total_distance": float(y[1:].sum())} for d, y, f in zip(designs, Y, front) if f),
        key=lambda r: r["total_distance"])
    out["all_points"] = [{"sigma": float(y[0]), "d": y[1:].tolist(), "pareto": bool(f)} for y, f in zip(Y, front)]
    model = fit_gp(Y[:, 1:], Y[:, 0], noise)
    out["precision_per_distance"] = gains(model)
    out["precision_per_distance_linear"] = linear_gains(Y[:, 1:], Y[:, 0], noise)
    path = (root or runs_root()) / "_optimize" / "report.json"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(out, indent=2))
    return out


# ----------------------------------------------------------------------------- CLI
def main(argv=None) -> None:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    sub = ap.add_subparsers(dest="cmd", required=True)
    s = sub.add_parser("propose", help="write the next batch file; prints its path, or DONE")
    s.add_argument("--campaign", choices=CAMPAIGNS, required=True)
    sub.add_parser("status")
    sub.add_parser("report")
    args = ap.parse_args(argv)
    if args.cmd == "propose":
        designs = next_batch(args.campaign)
        print(write_batch(args.campaign, designs) if designs else "DONE")
    elif args.cmd == "status":
        for c in CAMPAIGNS:
            ev = evaluations(c)
            done = [e for e in ev if e["sigma"] is not None]
            best = min((e["sigma"] for e in done), default=float("nan"))
            print(f"{c}: {len(batches(c))} batches, {len(done)}/{len(ev)} designs evaluated, best sigma {best:.3f}%")
    elif args.cmd == "report":
        r = report()
        print(json.dumps({k: r[k] for k in ("baseline_sigma", "noise_sigma", "pareto_front",
                                            "precision_per_distance", "precision_per_distance_linear")}, indent=2))


if __name__ == "__main__":
    sys.exit(main())
