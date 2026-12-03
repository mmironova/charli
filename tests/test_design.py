import json

import numpy as np
from pathlib import Path

import pytest

from detopt import analysis, fit, simulate, tagger
from detopt import design as design_module
from detopt.design import Design, card_values, render_card
from detopt.evaluate import DEFAULT_TEMPLATE, evaluate

CARDS = Path(__file__).resolve().parent.parent / "cards"
STOCK_CARD = CARDS / "delphes_card_IDEA.stock.tcl"
KEY4HEP_STOCK_CARD = Path(
    "/cvmfs/sw.hsf.org/key4hep/releases/2026-04-08/x86_64-almalinux9-gcc14.2.0-opt"
    "/delphes/master-e2vu45/cards/delphes_card_IDEA.tcl"
)

BASELINE = design_module.BASELINE.to_dict()
TEMPLATE = "r @@inner_radius_mm@@\nx0 @@material_x0_percent@@\nres @@hit_resolution_um@@\n"


def test_hash_is_stable_and_distinguishes_designs():
    a = Design(**BASELINE)
    b = Design(**BASELINE)
    c = Design(**{**BASELINE, "inner_radius_mm": 15.0})
    assert a.hash == b.hash
    assert a.hash != c.hash


def test_out_of_bounds_is_rejected():
    with pytest.raises(ValueError):
        Design(**{**BASELINE, "inner_radius_mm": 1.0})


def test_render_card_fills_every_placeholder(tmp_path):
    template = tmp_path / "t.tcl"
    template.write_text(TEMPLATE)
    card = render_card(Design(**BASELINE), template, tmp_path / "out" / "card.tcl")
    assert card.read_text() == "r 0.0137\nx0 0.000309\nres 3e-06\n"


def test_render_card_rejects_missing_or_unknown_placeholders(tmp_path):
    missing = tmp_path / "missing.tcl"
    missing.write_text("r @@inner_radius_mm@@\n")
    with pytest.raises(ValueError):
        render_card(Design(**BASELINE), missing, tmp_path / "a.tcl")

    unknown = tmp_path / "unknown.tcl"
    unknown.write_text(TEMPLATE + "b @@field_tesla@@\n")
    with pytest.raises(ValueError):
        render_card(Design(**BASELINE), unknown, tmp_path / "b.tcl")


def test_evaluate_runs_the_chain_once_and_then_uses_the_cache(tmp_path, monkeypatch):
    template = tmp_path / "t.tcl"
    template.write_text(TEMPLATE)
    calls = []

    monkeypatch.setattr(simulate, "simulate", lambda *a: calls.append("sim") or [])
    monkeypatch.setattr(analysis, "make_ntuples", lambda *a: calls.append("ntu") or [])
    monkeypatch.setattr(tagger, "train_and_apply", lambda *a: calls.append("tag") or [])
    monkeypatch.setattr(analysis, "make_histograms", lambda *a: calls.append("ana"))
    monkeypatch.setattr(
        fit, "expected_uncertainty", lambda *a: calls.append("fit") or {"sigma_mu_hcc": 0.02}
    )

    design = Design(**BASELINE)
    first = evaluate(design, n_events=10, seed=1, template=template, root=tmp_path)
    second = evaluate(design, n_events=10, seed=1, template=template, root=tmp_path)

    assert calls == ["sim", "ntu", "tag", "ana", "fit"]
    assert first == second
    assert first["sigma_mu_hcc"] == 0.02
    stored = json.loads((tmp_path / f"{design.run_name}_n10" / "result.json").read_text())
    assert stored["design"] == BASELINE


def test_baseline_renders_the_stock_idea_card_exactly(tmp_path):
    card = render_card(design_module.BASELINE, DEFAULT_TEMPLATE, tmp_path / "card.tcl")
    assert card.read_bytes() == STOCK_CARD.read_bytes()


def test_card_values_convert_to_si_units():
    values = card_values(
        Design(inner_radius_mm=15.0, material_x0_percent=0.5, hit_resolution_um=2.0)
    )
    assert values == {
        "inner_radius_mm": "0.015",  # m
        "material_x0_percent": "0.0004685",  # m of silicon: 0.5 % of 0.0937 m
        "hit_resolution_um": "2e-06",  # m
    }


def test_template_keeps_the_silicon_x0_used_for_the_conversion():
    line = next(l for l in DEFAULT_TEMPLATE.read_text().splitlines() if "@@" in l)
    columns = line.split()
    assert columns[5] == "@@material_x0_percent@@"
    assert float(columns[6]) == design_module.SILICON_X0_M


@pytest.mark.skipif(not KEY4HEP_STOCK_CARD.exists(), reason="Key4hep CVMFS not mounted")
def test_stock_reference_is_the_card_of_the_pinned_key4hep_release():
    assert STOCK_CARD.read_bytes() == KEY4HEP_STOCK_CARD.read_bytes()


def test_extended_range_is_built_but_marked_beyond_baseline():
    assert not design_module.BASELINE.beyond_baseline
    cld_radius = Design(**{**BASELINE, "inner_radius_mm": 12.5})
    assert cld_radius.beyond_baseline
    with pytest.raises(ValueError):
        cld_radius.check_allowed()
    cld_radius.check_allowed(beyond_baseline=True)


def test_below_the_extended_range_is_rejected_even_beyond_baseline():
    with pytest.raises(ValueError):
        Design(**{**BASELINE, "inner_radius_mm": 12.4})


def test_beyond_baseline_does_not_change_the_design_hash():
    a = Design(**{**BASELINE, "inner_radius_mm": 12.5})
    b = Design(**{**BASELINE, "inner_radius_mm": 12.5})
    assert a.hash == b.hash
    assert "beyond_baseline" not in a.to_dict()


def test_evaluate_runs_beyond_baseline_designs_only_when_allowed(tmp_path, monkeypatch):
    template = tmp_path / "t.tcl"
    template.write_text(TEMPLATE)
    monkeypatch.setattr(simulate, "simulate", lambda *a: [])
    monkeypatch.setattr(analysis, "make_ntuples", lambda *a: [])
    monkeypatch.setattr(tagger, "train_and_apply", lambda *a: [])
    monkeypatch.setattr(analysis, "make_histograms", lambda *a: None)
    monkeypatch.setattr(fit, "expected_uncertainty", lambda *a: {"sigma_mu_hcc": 0.02})

    design = Design(**{**BASELINE, "inner_radius_mm": 12.5})
    with pytest.raises(ValueError, match="beyond baseline"):
        evaluate(design, n_events=10, seed=1, template=template, root=tmp_path)
    assert not (tmp_path / f"{design.run_name}_n10").exists()

    result = evaluate(
        design, n_events=10, seed=1, template=template, root=tmp_path, beyond_baseline=True
    )
    assert result["beyond_baseline"] is True
    stored = json.loads((tmp_path / f"{design.run_name}_n10" / "result.json").read_text())
    assert stored["beyond_baseline"] is True

    baseline = evaluate(
        design_module.BASELINE, n_events=10, seed=1, template=template, root=tmp_path
    )
    assert baseline["beyond_baseline"] is False


def test_run_name_shows_the_parameters_and_keeps_rounded_twins_apart():
    base = design_module.BASELINE
    assert base.run_name == f"r13.70mm_mat0.330pctX0_res3.00um_{base.hash[:6]}"
    a, b = Design(14.0, 0.3, 3.0), Design(14.001, 0.3, 3.0)
    assert a.run_name.split("_")[:3] == b.run_name.split("_")[:3] and a.run_name != b.run_name


def test_seed_repeats_get_their_own_run_directory():
    from detopt.evaluate import run_name
    base = design_module.BASELINE
    assert run_name(base) == run_name(base, 1) == base.run_name
    assert run_name(base, 3) == base.run_name + "_seed3"
    assert run_name(base, 1, 100000) == base.run_name
    assert run_name(base, 3, 500000) == base.run_name + "_n500k_seed3"


# --- five-layer designs (outer_layers) ---------------------------------------------------
from detopt.design import (VERTEX_BASELINE, card_text, format_outer_layers,  # noqa: E402
                           parse_outer_layers)

STOCK_TEXT = STOCK_CARD.read_text()
FIVE = Design.from_layers((13.7, 20.0, 30.0, 120.0, 300.0), (0.075, 0.1, 0.2, 0.5, 0.6), (2.5, 3.0, 4.0, 5.0, 10.0))


def vertex_rows(text):
    rows = [l.split() for l in text.splitlines() if l.split()[:2] in (["1", "VTXLOW"], ["1", "VTXHIGH"])]
    return sorted(([float(v) for v in r[2:]] for r in rows), key=lambda r: r[2])


def test_three_parameter_designs_keep_their_identity():
    # existing results are addressed by these: $DETOPT_RUNS/r13.70mm_mat0.330pctX0_res3.00um_1f58ca*
    assert design_module.BASELINE.hash.startswith("1f58ca")
    assert set(BASELINE) == {"inner_radius_mm", "material_x0_percent", "hit_resolution_um"}
    assert Design(**BASELINE).outer_layers is None


def test_five_layer_design_with_stock_values_gives_the_stock_geometry():
    stock = Design.from_layers(*(VERTEX_BASELINE[k] for k in ("radius_mm", "material_x0_percent", "hit_resolution_um")))
    text = card_text(stock, DEFAULT_TEMPLATE.read_text())
    assert np.allclose(vertex_rows(text), vertex_rows(STOCK_TEXT), rtol=1e-9, atol=0)
    assert stock.hash != design_module.BASELINE.hash and "_vtx5_" in stock.run_name


def test_five_layer_rows_are_rewritten_and_nothing_else():
    text = card_text(FIVE, DEFAULT_TEMPLATE.read_text())
    rows, stock = vertex_rows(text), vertex_rows(STOCK_TEXT)
    for (r_mm, pct, um), row, ref in zip(FIVE.layers(), rows, stock):
        scale = r_mm / 1e3 / ref[2]
        assert np.allclose(row[:2], np.array(ref[:2]) * scale, rtol=1e-8)          # same coverage
        assert np.isclose(row[2], r_mm / 1e3) and np.isclose(row[3] / row[4], pct / 100)
        assert row[8] == row[9] == pytest.approx(um * 1e-6) and row[4:8] == ref[4:8] and row[10] == ref[10]
    other = lambda t: [l for l in t.splitlines() if l.split()[:2] not in (["1", "VTXLOW"], ["1", "VTXHIGH"])]  # noqa: E731
    assert other(text) == other(STOCK_TEXT)


@pytest.mark.parametrize("radii, material, resolution", [
    ((13.7, 40.0, 30.0, 120.0, 300.0), (0.33,) * 5, (3.0,) * 5),     # not ordered
    ((13.7, 14.5, 30.0, 120.0, 300.0), (0.33,) * 5, (3.0,) * 5),     # gap < 1.6 mm
    ((13.7, 23.7, 34.0, 141.0, 345.0), (0.33,) * 5, (3.0,) * 5),     # outside the envelope
    ((13.7, 23.7, 34.0, 141.0, 315.0), (0.33, 0.33, 0.33, 0.1, 0.44), (3.0,) * 5),  # outer material
    ((13.7, 23.7, 34.0, 141.0, 315.0), (0.33,) * 5, (3.0, 1.0, 3.0, 3.0, 7.0)),     # resolution
])
def test_invalid_five_layer_designs_are_rejected(radii, material, resolution):
    with pytest.raises(ValueError):
        Design.from_layers(radii, material, resolution)


def test_five_layer_design_round_trips_through_json_and_the_command_line():
    d = Design(**json.loads(json.dumps(FIVE.to_dict())))
    assert d == FIVE and d.hash == FIVE.hash
    assert parse_outer_layers(format_outer_layers(FIVE)) == FIVE.outer_layers
    assert parse_outer_layers("") is None and format_outer_layers(design_module.BASELINE) == ""


def test_evaluate_stores_five_layer_designs(tmp_path, monkeypatch):
    monkeypatch.setattr(simulate, "simulate", lambda *a: [])
    monkeypatch.setattr(analysis, "make_ntuples", lambda *a: [])
    monkeypatch.setattr(tagger, "train_and_apply", lambda *a: [])
    monkeypatch.setattr(analysis, "make_histograms", lambda *a: None)
    monkeypatch.setattr(fit, "expected_uncertainty", lambda *a: {"sigma_mu_hcc": 0.02})
    result = evaluate(FIVE, n_events=10, seed=2, root=tmp_path)
    run = tmp_path / f"{FIVE.run_name}_n10_seed2"
    assert Design(**json.loads((run / "design.json").read_text())) == FIVE
    assert result["design"]["outer_layers"][3] == [300.0, 0.6, 10.0]
    assert vertex_rows((run / "card.tcl").read_text())[4][2] == pytest.approx(0.3)
