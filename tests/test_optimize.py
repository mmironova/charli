"""detopt/optimize.py on a fake run directory (analytic sigma_mu_hcc, no Slurm).

The BoTorch tests need DETOPT_PYLIB on the path: ./run.sh python -m pytest tests/test_optimize.py
"""

import json
import sys
import time
from pathlib import Path

import numpy as np
import pytest

from detopt import analysis, optimize, simulate, tagger
from detopt.design import BASELINE, Design
from detopt.evaluate import run_name

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "scripts"))


def _write(root, design, sigma, seed=1):
    d = root / run_name(design, seed)
    d.mkdir(parents=True, exist_ok=True)
    (d / "result.json").write_text(json.dumps({
        "n_events": optimize.n_events(), "seed": seed, "analysis_version": analysis.SELECTION_VERSION,
        "simulation_version": simulate.SIMULATION_VERSION,
        "tagger": tagger.description(), "sigma_mu_hcc": sigma}))


def _truth(d):
    """Analytic sigma_mu_hcc (fraction): radius matters most, resolution least."""
    d = np.asarray(d)
    return 0.020 * (1 - 0.15 * d[0] - 0.08 * d[1] - 0.02 * d[2] + 0.03 * d[0] * d[1])


def _fake_campaign_root(tmp_path, noise=0.0002):
    rng = np.random.default_rng(5)
    _write(tmp_path, BASELINE, _truth([0, 0, 0]))
    for s in optimize.NOISE_SEEDS[1:]:
        _write(tmp_path, BASELINE, _truth([0, 0, 0]) + rng.normal(0, noise), seed=s)
    return rng


def test_distances_are_0_at_the_baseline_and_1_at_the_aggressive_bound():
    assert np.allclose(optimize.distances(BASELINE), 0)
    assert np.allclose(optimize.distances(Design(**optimize.AGGRESSIVE)), 1)
    d = np.array([0.5, 0.25, 0.75])
    assert np.allclose(optimize.distances(optimize.design_at(d)), d, atol=0.01)
    assert optimize.design_at([0, 0, 0]) == BASELINE


def test_grid_is_3x4x4_at_the_scan_values_in_a_fixed_order():
    import scan

    grid = optimize.grid_designs()
    assert len(grid) == len(set(grid)) == 48 and grid == optimize.grid_designs()
    on_axis = [g for g in grid if sum(getattr(g, p) != getattr(BASELINE, p) for p in optimize.PARAMS) <= 1]
    scan_points = {Design(**{**BASELINE.to_dict(), p: v}) for p, vs in scan.SCAN.items() for v in vs}
    assert len(on_axis) == 9 and set(on_axis) <= scan_points  # 1D-scan results are reused
    assert all(np.all((optimize.distances(g) >= -1e-9) & (optimize.distances(g) <= 1 + 1e-9)) for g in grid)


def test_batch_lines_round_trip_exactly():
    for g in optimize.grid_designs()[:10] + [BASELINE]:
        assert optimize.parse_line(optimize.design_line(g)) == g


def test_grid_resumes_and_resubmits_a_failed_design_once(tmp_path):
    _fake_campaign_root(tmp_path)
    grid = optimize.grid_designs()
    _write(tmp_path, grid[3], 0.019)  # e.g. a 1D-scan point: already evaluated
    first = optimize.next_batch("grid", tmp_path)
    assert first == [g for g in grid if g not in (BASELINE, grid[3])]  # in grid order
    optimize.write_batch("grid", first, tmp_path)
    for g in first[1:]:          # every design but one finishes
        _write(tmp_path, g, _truth(optimize.distances(g)))
    assert optimize.next_batch("grid", tmp_path) == [first[0]]  # retried once
    optimize.write_batch("grid", [first[0]], tmp_path)
    assert optimize.next_batch("grid", tmp_path) == []          # then given up


botorch = pytest.importorskip("botorch")
FAST = {"mc_samples": 16, "num_restarts": 2, "raw_samples": 32}  # the real runs use optimize.EFFORT


def test_bo_loop_improves_the_front_and_report_ranks_the_parameters(tmp_path):
    start = time.monotonic()
    rng = _fake_campaign_root(tmp_path)
    for _ in range(3):
        designs = optimize.next_batch("bo", tmp_path, budget=12, q=4, effort=FAST)
        assert designs and len(designs) <= 4
        optimize.write_batch("bo", designs, tmp_path)
        for g in designs:
            _write(tmp_path, g, _truth(optimize.distances(g)) + rng.normal(0, 0.0002))
    assert optimize.next_batch("bo", tmp_path, budget=12, q=4, effort=FAST) == []
    rep = optimize.report(tmp_path)
    hv = rep["campaigns"]["bo"]["hypervolume"]
    assert len(hv) == 12 and hv[-1] > hv[3] > 0 and all(b >= a - 1e-12 for a, b in zip(hv, hv[1:]))
    assert rep["pareto_front"][0]["total_distance"] == 0  # the baseline is on the front
    gain = {p: rep["precision_per_distance"][p]["gain_full_range"] for p in optimize.PARAMS}
    assert gain["inner_radius_mm"] > gain["hit_resolution_um"]
    assert time.monotonic() - start < 60
