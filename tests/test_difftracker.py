"""difftracker: analytic resolution model, optimiser and IDEA card reader.

Skipped without JAX (pip install -r requirements-fast.txt).
"""
import numpy as np
import pytest

jax = pytest.importorskip("jax")
pytest.importorskip("optax")
import jax.numpy as jnp  # noqa: E402

from detopt.design import BASELINE, Design  # noqa: E402
from difftracker import (design_matrix, make_objective, measurement_covariance,  # noqa: E402
                         optimise_multistart, params_from_radii, radii_from_params, resolutions,
                         resolutions_vs_pt, simple_tracker, track_covariance)
from difftracker.idea_card import (idea_tracker, parse_rows, render, tracker_for_design,  # noqa: E402
                                   tracker_from_card)
from difftracker.model import _geometry, highland_theta0  # noqa: E402

HIGH_PT = 1e6  # GeV: straight track, no scattering to speak of


def no_material(radii, sigma=10e-6):
    return simple_tracker(radii, sigma, 1e-12, 0.001, 1e-12, 2.0)


# --- model ------------------------------------------------------------------------------
def test_gluckstern_equal_spacing():
    # Gluckstern (1963): N equally spaced points over a lever arm L, no scattering:
    # var(kappa) = sigma^2 / L^4 * 720 (N-1)^3 / ((N-2) N (N+1) (N+2)).
    n, length, sigma = 12, 1.0, 10e-6
    radii = np.linspace(0.05, 0.05 + length, n)
    cov = track_covariance(no_material(radii, sigma), pt=HIGH_PT)
    expected = sigma**2 / length**4 * 720 * (n - 1) ** 3 / ((n - 2) * n * (n + 1) * (n + 2))
    assert np.isclose(cov[2, 2], expected, rtol=1e-4)


def test_design_matrix_high_pt_is_parabola():
    radii = np.array([0.02, 0.1, 0.5, 1.0])
    a = np.array(design_matrix(no_material(radii), pt=HIGH_PT))
    assert np.allclose(a, np.stack([np.ones(4), radii, 0.5 * radii**2], axis=1), rtol=1e-6)


def test_d0_two_layers_straight():
    # Two layers, straight track: sigma_d0^2 = sigma^2 (r1^2 + r2^2) / (r2 - r1)^2.
    r1, r2, sigma = 0.02, 0.05, 5e-6
    trk = no_material([r1, r2], sigma)
    a = design_matrix(trk, HIGH_PT)[:, :2]
    v = measurement_covariance(trk, HIGH_PT)
    cov = jnp.linalg.inv(a.T @ jnp.linalg.solve(v, a))
    assert np.isclose(cov[0, 0], sigma**2 * (r1**2 + r2**2) / (r2 - r1) ** 2, rtol=1e-5)


def test_covariance_matches_toy_monte_carlo():
    # Independent toy: scattering kicks and measurement noise drawn explicitly, then an
    # optimal (GLS) fit. pT high enough that crossing angles are negligible.
    rng = np.random.default_rng(1)
    radii = np.array([0.015, 0.03, 0.05, 0.2, 0.5, 1.0])
    trk = simple_tracker(radii, 5e-6, 0.005, 0.01, 0.002, 2.0)
    pt = 20.0
    r_s = np.concatenate([[0.01], radii])
    th0 = np.array(highland_theta0(pt, jnp.array(np.concatenate([[0.002], np.full(6, 0.005)]))))
    n_toys = 200_000
    kicks = rng.normal(0, th0, size=(n_toys, 7))
    lever = np.clip(radii[:, None] - r_s[None, :], 0, None)
    y = kicks @ lever.T + rng.normal(0, 5e-6, size=(n_toys, 6))
    a = np.stack([np.ones(6), radii, 0.5 * radii**2], axis=1)
    v = np.diag(np.full(6, 5e-6**2)) + lever @ np.diag(th0**2) @ lever.T
    fit = np.linalg.solve(a.T @ np.linalg.solve(v, a), a.T @ np.linalg.solve(v, y.T)).T
    assert np.allclose(fit.std(axis=0), np.sqrt(np.diag(track_covariance(trk, pt))), rtol=0.01)


def test_exact_lever_arm_is_straight_line_lever_at_high_pt():
    # A straight track turned by a small angle at r_j moves the r*phi hit at r_i by
    # (r_i - r_j) times that angle.
    radii = np.array([0.015, 0.03, 0.05, 0.2, 0.5, 1.0])
    trk = simple_tracker(radii, 5e-6, 0.005, 0.01, 0.002, 2.0)
    lever = np.array(_geometry(trk, HIGH_PT, jnp.pi / 2)[2])[:, :7]  # transverse kicks
    r_s = np.concatenate([[0.01], radii])
    assert np.allclose(lever, np.clip(radii[:, None] - r_s[None, :], 0, None), atol=1e-9)


def test_no_longitudinal_kick_at_ninety_degrees():
    trk = tracker_for_design(BASELINE)
    kick = np.array(_geometry(trk, 1.0, jnp.pi / 2)[3])
    assert np.allclose(kick[kick.size // 2:], 0.0, atol=1e-18)


def test_d0_resolution_falls_with_momentum():
    # The small-arc lever arm made sigma_d0 rise again below 1.1 GeV in IDEA.
    p = jnp.array([0.3, 0.5, 0.7, 0.9, 1.0, 1.2, 1.5, 2.0, 5.0, 20.0, 50.0])
    s_d0 = np.array(resolutions_vs_pt(tracker_for_design(BASELINE), p, jnp.pi / 2)[0])
    assert np.all(np.diff(s_d0) < 0)


# Delphes' own mean Track.ErrorD0 [um] (TrackCovariance, KalmanCovT) for single muons,
# theta uniform in 80-100 degrees, the stock IDEA card at the baseline design:
# $DETOPT_RUNS/_fullsim/d0_resolution.json (fullsim/run_sim.sh, fullsim/fit.py), 2026-12-02.
DELPHES_D0_ERR_UM = {  # p [GeV]: (full card, drift chamber as material only)
    1.0: (14.215, 14.216), 2.0: (8.336, 8.338), 5.0: (4.471, 4.474),
    10.0: (2.966, 2.975), 20.0: (2.271, 2.315), 50.0: (1.935, 2.055)}


@pytest.mark.parametrize("p", sorted(DELPHES_D0_ERR_UM))
def test_matches_delphes_own_d0_error(p):
    thetas = np.radians(np.linspace(80, 100, 41))
    for dch, ref in zip((True, False), DELPHES_D0_ERR_UM[p]):
        trk = tracker_for_design(BASELINE, drift_chamber_measures=dch)
        mean = np.mean([float(resolutions(trk, p * np.sin(t), t)[0]) for t in thetas]) * 1e6
        assert np.isclose(mean, ref, rtol=0.005), (p, dch, mean, ref)


def test_unreached_layers_carry_no_information():
    # pT = 0.3 GeV at 2 T curls up within 2R = 1 m: the 1.5 m layer must not matter.
    base = simple_tracker([0.02, 0.05, 0.3, 0.8], 5e-6, 0.003, 0.01, 0.003, 2.0)
    extra = simple_tracker([0.02, 0.05, 0.3, 0.8, 1.5], 5e-6, 0.003, 0.01, 0.003, 2.0)
    assert np.allclose(track_covariance(base, 0.3), track_covariance(extra, 0.3), rtol=1e-9)


def test_smaller_polar_angle_is_worse_at_low_momentum():
    trk = tracker_for_design(BASELINE)
    s90, _ = resolutions(trk, 1.0, jnp.pi / 2)
    s80, _ = resolutions(trk, 1.0 * np.sin(np.radians(80)), np.radians(80))  # same p
    assert s80 > s90


def test_gradient_matches_finite_difference():
    radii = jnp.array([0.015, 0.03, 0.05, 0.2, 0.5, 1.0])
    trk = simple_tracker(radii, 5e-6, 0.005, 0.01, 0.002, 2.0)
    f = lambda r: resolutions(trk._replace(radii=r), 3.0)[0]
    g = jax.grad(f)(radii)
    eps = 1e-7
    fd = jnp.array([(f(radii.at[i].add(eps)) - f(radii.at[i].add(-eps))) / (2 * eps) for i in range(6)])
    assert np.allclose(g, fd, rtol=1e-4)


# --- optimiser --------------------------------------------------------------------------
def test_parametrisation_round_trip():
    radii = jnp.array([0.02, 0.04, 0.3, 0.9])
    z = params_from_radii(radii, 0.013, 1.0, 0.005)
    assert np.allclose(radii_from_params(z, 0.013, 1.0, 0.005), radii, rtol=1e-6)


def test_optimiser_recovers_gluckstern_optimum():
    # Without scattering, the best curvature resolution over a fixed lever arm puts a
    # quarter of the layers at each end and half in the middle.
    n, r_min, r_max = 8, 0.1, 1.1
    template = no_material(np.linspace(0.15, 1.05, n))
    obj = make_objective(template, jnp.array([HIGH_PT]), r_min, r_max, min_gap=0.0, w_d0=0.0)
    z, _, _ = optimise_multistart(obj, jax.random.normal(jax.random.PRNGKey(0), (64, n + 1)), steps=3000, lr=0.05)
    r = np.array(radii_from_params(z, r_min, r_max, 0.0))
    assert np.allclose(r[:2], 0.1, atol=0.02)
    assert np.allclose(r[2:6], 0.6, atol=0.03)
    assert np.allclose(r[6:], 1.1, atol=0.02)


# --- IDEA card --------------------------------------------------------------------------
def test_card_rows():
    rows = parse_rows(render(BASELINE))
    barrel = [r for r in rows if r.kind == 1]
    assert sum(r.label == "DCH" for r in barrel) == 112
    inner = min((r for r in barrel if r.label == "VTXLOW"), key=lambda r: r.r)
    assert np.isclose(inner.r, 0.0137) and np.isclose(inner.w, 0.000309) and np.isclose(inner.rphi_sigma, 3e-6)
    assert np.isclose(min(r.r for r in barrel), 0.01)  # beam pipe


def test_baseline_tracker():
    trk = tracker_for_design(BASELINE)
    assert trk.b_field == 2.0
    assert trk.radii.shape[0] == 5 + 112 + 2 + 1  # vertex, drift chamber, wrapper, preshower
    assert np.all(np.diff(np.array(trk.radii)) > 0)
    assert np.isclose(trk.x_over_x0[0], BASELINE.material_x0_percent / 100)


def test_idea_tracker_matches_rendered_card():
    d = Design(15.6, 0.16, 5.0)
    a = resolutions_vs_pt(tracker_for_design(d), jnp.array([1.0, 10.0]), jnp.pi / 2)
    b = resolutions_vs_pt(idea_tracker(15.6, 0.16, 5.0), jnp.array([1.0, 10.0]), jnp.pi / 2)
    assert np.allclose(a, b, rtol=1e-9)


def test_design_trends():
    # Smaller radius, less material and better resolution each improve sigma_d0.
    s = lambda *x: float(resolutions(idea_tracker(*x), 2.0)[0])
    base = s(13.7, 0.33, 3.0)
    assert s(12.5, 0.33, 3.0) < base < s(17.5, 0.33, 3.0)
    assert s(13.7, 0.075, 3.0) < base < s(13.7, 0.66, 3.0)
    assert s(13.7, 0.33, 2.0) < base < s(13.7, 0.33, 6.0)


def test_drift_chamber_as_material_only_loses_momentum_resolution():
    full = resolutions(tracker_for_design(BASELINE), 10.0)[1]
    vtxwrap = resolutions(tracker_for_design(BASELINE, drift_chamber_measures=False), 10.0)[1]
    assert vtxwrap > full


def test_idea_gradients_match_finite_differences():
    x = jnp.array([13.7, 0.33, 3.0])
    base = tracker_for_design(BASELINE)
    f = lambda x: resolutions(idea_tracker(*x, base=base), 2.0)[0]
    g = jax.grad(f)(x)
    eps = jnp.array([1e-4, 1e-5, 1e-4])
    fd = jnp.array([(f(x.at[i].add(eps[i])) - f(x.at[i].add(-eps[i]))) / (2 * eps[i]) for i in range(3)])
    assert np.allclose(g, fd, rtol=1e-4)
