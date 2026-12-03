"""difftracker.vertex: five-layer layouts, objective and optimiser. Skipped without JAX."""
import dataclasses

import numpy as np
import pytest

jax = pytest.importorskip("jax")
pytest.importorskip("scipy")
import jax.numpy as jnp  # noqa: E402

from detopt.design import BASELINE, VERTEX_BASELINE  # noqa: E402
from difftracker import full, vertex  # noqa: E402
from difftracker.idea_card import detector_for_design  # noqa: E402


@pytest.fixture(scope="module")
def layout():
    return vertex.baseline_layout()


def tracks(n=8):
    p = np.geomspace(0.7, 20, n); th = np.radians(np.linspace(25, 90, n))
    return jnp.asarray(p * np.sin(th)), jnp.asarray(th), jnp.full(n, 0.13957)


def test_baseline_values_are_the_card(layout):
    r, x, s = vertex.baseline_values()
    assert np.allclose(np.asarray(layout.r0) * 1e3, VERTEX_BASELINE["radius_mm"])
    det = vertex.detector(layout, jnp.asarray(r) / 1e3, jnp.asarray(x) / 100, jnp.asarray(s) / 1e6)
    ref = detector_for_design(BASELINE)
    for a, b in zip(det, ref):
        if not isinstance(a, float):
            assert np.allclose(np.asarray(a), np.asarray(b), rtol=1e-12)


def test_length_scales_with_radius(layout):
    r, x, s = (jnp.asarray(v) for v in vertex.baseline_values())
    det = vertex.detector(layout, 2 * r / 1e3, x / 100, s / 1e6)
    i = np.asarray(layout.idx)
    assert np.allclose(np.asarray(det.hi)[i], 2 * np.asarray(layout.hi0))
    assert np.isclose(vertex.silicon_area_m2(layout, 2 * r), 4 * vertex.silicon_area_m2(layout, r))


def test_metrics_and_gradients_finite(layout):
    met = vertex.make_metrics(layout, tracks())
    r, x, s = (jnp.asarray(v) for v in vertex.baseline_values())
    g = jax.grad(lambda r, x, s: met(r, x, s)["J"], argnums=(0, 1, 2))(r, x, s)
    assert all(np.all(np.isfinite(np.asarray(v))) for v in g)
    assert float(g[0][0]) > 0 and float(g[2][0]) > 0  # layer 1: smaller radius, better resolution help


def test_optimiser_improves_and_respects_bounds(layout):
    met = vertex.make_metrics(layout, tracks())
    prob = vertex.default_problem(lam_area=0.02, lam_effort=0.05)
    res = vertex.optimise(met, prob, layout=layout, n_random=0, maxiter=15)
    j0 = float(met(*(jnp.asarray(v) for v in vertex.baseline_values()))["J"])
    assert res["loss"] < j0
    r = np.array(res["radius_mm"])
    assert r[0] >= 13.7 - 1e-6 and r[-1] <= 340 + 1e-6 and np.all(np.diff(r) >= 1.6 - 1e-6)
    for vals, b in ((res["material_pct"], prob.material_bounds), (res["resolution_um"], prob.resolution_bounds)):
        assert np.all(np.asarray(vals) >= b[:, 0] - 1e-9) and np.all(np.asarray(vals) <= b[:, 1] + 1e-9)


def test_thin_film_values_and_weighted_area(layout):
    r, x, s, w = vertex.thin_film_values(vertex.THIN_FILM_LAYERS["outer"])
    assert np.allclose(x[3:], vertex.THIN_FILM["material_x0_percent"]) and np.allclose(s[:3], 3.0)
    full_area = vertex.silicon_area_m2(layout, r)
    weighted = vertex.silicon_area_m2(layout, r, weight=w)
    assert weighted < full_area and np.isclose(vertex.silicon_area_m2(layout, r, weight=np.ones(5)), full_area)


def test_rendered_design_card_matches_vertex_layout(layout):
    # scripts/difftracker_physics_bridge.py evaluates detopt designs on the rendered card;
    # at the baseline it must give the vertex layout's J.
    import importlib.util
    from pathlib import Path
    spec = importlib.util.spec_from_file_location(
        "bridge", Path(__file__).resolve().parents[1] / "scripts" / "difftracker_physics_bridge.py")
    bridge = importlib.util.module_from_spec(spec); spec.loader.exec_module(bridge)
    trk = tracks()
    m = bridge.impact_metrics(dataclasses.asdict(BASELINE), trk)
    j = vertex.make_metrics(layout, trk)(*(jnp.asarray(v) for v in vertex.baseline_values()))["J"]
    assert np.isclose(m["J"], float(j), rtol=1e-9)


def test_five_layer_card_is_the_optimiser_detector(layout):
    # detopt renders a five-layer design (detopt.design.card_text); the card read back must be
    # the detector difftracker.vertex optimised (radii, scaled lengths, material, resolution).
    from detopt.design import Design
    r = np.array([13.7, 20.0, 30.0, 120.0, 300.0]); x = np.array([0.075, 0.1, 0.2, 0.5, 0.6])
    s = np.array([2.5, 3.0, 4.0, 5.0, 10.0])
    card = detector_for_design(Design.from_layers(r, x, s))
    opt = vertex.detector(layout, jnp.asarray(r) / 1e3, jnp.asarray(x) / 100, jnp.asarray(s) / 1e6)
    for name in ("pos", "lo", "hi", "x_over_x0", "m_sigma"):
        assert np.allclose(np.asarray(getattr(card, name)), np.asarray(getattr(opt, name)), rtol=1e-8, atol=0), name


def test_improve_only_caps_bounds_at_the_baseline(layout):
    prob = vertex.default_problem(free=("material", "resolution"), lam_effort=0.05)
    r, x, s = vertex.baseline_values()
    assert np.all(prob.material_bounds[:, 1] <= x + 1e-12) and np.all(prob.resolution_bounds[:, 1] <= s + 1e-12)
    met = vertex.make_metrics(layout, tracks())
    res = vertex.optimise(met, prob, layout=layout, n_random=0, maxiter=15)
    assert res["effort"] >= -1e-9  # upgrades only: no credit from degrading a layer
    sym = vertex.default_problem(free=("material", "resolution"), improve_only=False)
    assert np.all(sym.material_bounds[3:, 1] > x[3:])
