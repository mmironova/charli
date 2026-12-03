"""difftracker.full: five-parameter model with barrels, disks and z measurements.

Skipped without JAX (pip install -r requirements-fast.txt).
"""
import numpy as np
import pytest

jax = pytest.importorskip("jax")
import jax.numpy as jnp  # noqa: E402

from detopt.design import BASELINE  # noqa: E402
from difftracker import full, resolutions  # noqa: E402
from difftracker.full import Detector  # noqa: E402
from difftracker.idea_card import (detector_for_design, idea_detector, tracker_for_design,  # noqa: E402
                                   vertex_barrel_layers)

MUON, PION = 0.1056583755, 0.13957039
HIGH_PT = 1e6


def barrels(radii, sigma, x_over_x0=1e-12, half_length=10.0, b=2.0):
    """Barrel layers each measuring r*phi and z with the same resolution."""
    n = len(radii)
    return Detector(is_disk=jnp.zeros(n, bool), pos=jnp.asarray(radii, float),
                    lo=jnp.full(n, -half_length), hi=jnp.full(n, half_length),
                    x_over_x0=jnp.full(n, x_over_x0), m_layer=jnp.repeat(jnp.arange(n), 2),
                    m_side=jnp.tile(jnp.array([0, 1]), n), m_stereo=jnp.tile(jnp.array([0.0, np.pi / 2]), n),
                    m_sigma=jnp.full(2 * n, sigma), b_field=b)


def test_two_layers_straight_z0():
    # Two z measurements, straight track at 90 degrees, no material:
    # sigma_z0^2 = sigma^2 (r1^2 + r2^2) / (r2 - r1)^2 (z0 and cot(theta) from two points).
    r1, r2, s = 0.02, 0.05, 5e-6
    res = full.resolutions(barrels([r1, r2], s), HIGH_PT, jnp.pi / 2)
    assert np.isclose(res[1], s * np.sqrt(r1**2 + r2**2) / (r2 - r1), rtol=1e-6)


def test_transverse_limit_equals_barrel_model():
    # Near 90 degrees the full model's d0 and pT resolution are those of difftracker.model.
    det, trk = detector_for_design(BASELINE), tracker_for_design(BASELINE)
    for p, th in ((1.0, 90.0), (1.0, 80.0), (10.0, 85.0)):
        t = np.radians(th)
        a = full.resolutions(det, p * np.sin(t), t)
        b = resolutions(trk, p * np.sin(t), t)
        assert np.isclose(a[0], b[0], rtol=2e-3), (p, th)


def test_no_jump_at_ninety_degrees():
    det = detector_for_design(BASELINE)
    r = [full.resolutions(det, 1.0, np.radians(th)) for th in (89.999, 90.0, 90.001)]
    assert np.allclose(r[0], r[1], rtol=1e-4) and np.allclose(r[1], r[2], rtol=1e-4)


# Delphes' own errors (TrackCovariance, KalmanCovT), stock IDEA card at the baseline design,
# one particle from the origin: $DETOPT_RUNS/_difftracker/delphes_errors.json
# (scripts/delphes_error_grid.py, 2026-12-03). ErrorD0 and ErrorDZ in mm, ErrorCtgTheta.
DELPHES = {  # (pdg id, p [GeV], theta [deg]): (ErrorD0, ErrorDZ, ErrorCtgTheta)
    (13, 1.0, 90.0): (14.1203e-3, 14.1204e-3, 0.00114861),
    (13, 1.0, 30.0): (37.2202e-3, 73.2149e-3, 0.00646342),
    (13, 2.0, 10.0): (93.2113e-3, 534.444e-3, 0.0473594),     # disks
    (13, 10.0, 15.0): (11.8374e-3, 39.4544e-3, 0.00344968),
    (211, 0.5, 12.0): (293.323e-3, 1406.54e-3, 0.124646),
    (211, 5.0, 20.0): (14.6501e-3, 38.8553e-3, 0.00339614),
    (211, 50.0, 70.0): (1.95231e-3, 1.96421e-3, 3.74343e-05),
}


@pytest.mark.parametrize("key", sorted(DELPHES))
def test_matches_delphes_own_errors(key):
    pid, p, th = key
    t = np.radians(th)
    r = full.resolutions(detector_for_design(BASELINE), p * np.sin(t), t, MUON if pid == 13 else PION)
    ref = DELPHES[key]
    assert np.allclose([r[0] * 1e3, r[1] * 1e3, r[4]], ref, rtol=1e-3), (key, r)


def test_idea_detector_inner_layer():
    det = idea_detector(15.6, 0.16, 5.0)
    i = int(vertex_barrel_layers(det)[0])
    assert np.isclose(det.pos[i], 0.0156) and np.isclose(det.x_over_x0[i], 0.0016)
    assert np.allclose(det.m_sigma[det.m_layer == i], 5e-6)
    assert np.allclose(np.asarray(det.pos)[vertex_barrel_layers(det)], [0.0156, 0.0237, 0.034, 0.141, 0.315])


@pytest.mark.parametrize("theta_deg", [90.0, 40.0, 15.0])
def test_gradients_match_finite_differences(theta_deg):
    base = detector_for_design(BASELINE)
    t = np.radians(theta_deg)
    x = jnp.array([13.7, 0.33, 3.0])

    def f(x):
        r = full.resolutions(idea_detector(*x, base=base), 2.0 * np.sin(t), t)
        return jnp.log(r[0]) + jnp.log(r[1])

    g = jax.grad(f)(x)
    assert np.all(np.isfinite(g))
    eps = jnp.array([1e-4, 1e-5, 1e-4])
    fd = jnp.array([(f(x.at[i].add(eps[i])) - f(x.at[i].add(-eps[i]))) / (2 * eps[i]) for i in range(3)])
    assert np.allclose(g, fd, rtol=1e-4, atol=1e-8)
