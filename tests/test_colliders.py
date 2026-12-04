"""Collider configurations (detopt/colliders/) and the MAIA (muon collider) card template."""

import hashlib
import importlib.util
import json
import re
import shutil
from pathlib import Path

import pytest

from detopt import colliders, simulate
from detopt import design as design_module
from detopt.colliders import muon_collider
from detopt.design import Design, baseline, card_values, render_card
from detopt.evaluate import evaluate

REPO = Path(__file__).resolve().parent.parent
MAIA_TEMPLATE = REPO / "cards" / "maia_template.tcl"


def _old_hash(d: dict) -> str:
    """Design.hash as it was before collider configurations (FCC-ee cache keys)."""
    text = json.dumps({k: round(float(v), 6) for k, v in d.items()}, sort_keys=True)
    return hashlib.sha256(text.encode()).hexdigest()[:12]


def test_fcc_ee_is_the_default_and_keeps_its_identity():
    b = design_module.BASELINE
    assert b.collider == "fcc-ee" and b == baseline()
    assert b.to_dict() == colliders.get("fcc-ee").baseline
    assert b.hash == _old_hash(b.to_dict())
    assert Design(14.0, 0.3, 3.0).hash == _old_hash({"inner_radius_mm": 14.0, "material_x0_percent": 0.3,
                                                      "hit_resolution_um": 3.0})
    assert design_module.BOUNDS == colliders.get("fcc-ee").bounds
    assert render_card(b, None, Path("/dev/null")) and b.config.template.name == "idea_template.tcl"


def test_muon_collider_baseline_values_and_bounds():
    m = baseline("muon-collider")
    assert m.parameters() == {"inner_radius_mm": 30.0, "material_x0_percent": 0.2127, "hit_resolution_um": 5.0}
    assert not m.beyond_baseline
    m.check_allowed()
    assert m.config.detector == "MAIA" and m.config.template == MAIA_TEMPLATE


def test_same_numbers_on_two_colliders_are_two_designs():
    params = baseline("muon-collider").parameters()
    with pytest.raises(ValueError):  # 30 mm is far outside the FCC-ee bounds
        Design(**params)
    a = Design(**{**params, "inner_radius_mm": 15.0, "material_x0_percent": 0.3, "hit_resolution_um": 3.0})
    b = Design(**{**params, "inner_radius_mm": 30.0, "material_x0_percent": 0.3, "hit_resolution_um": 3.0},
               collider="muon-collider")
    assert a.hash != b.hash
    assert b.run_name.startswith("mucoll_r30.00mm_") and not a.run_name.startswith("mucoll_")


def test_to_dict_round_trips_and_names_only_non_default_colliders():
    m = baseline("muon-collider")
    assert m.to_dict()["collider"] == "muon-collider"
    assert Design(**m.to_dict()) == m
    assert "collider" not in design_module.BASELINE.to_dict()


def test_muon_collider_bounds_and_beyond_baseline():
    base = baseline("muon-collider").parameters()
    assert muon_collider.BOUNDS["inner_radius_mm"] == (26.0, 40.0)
    assert muon_collider.EXTENDED_BOUNDS == muon_collider.BOUNDS  # no beyond-baseline range
    for r in (26.0, 27.0, 40.0):
        d = Design(**{**base, "inner_radius_mm": r}, collider="muon-collider")
        assert not d.beyond_baseline
        d.check_allowed()
    for r in (25.9, 40.1):
        with pytest.raises(ValueError):
            Design(**{**base, "inner_radius_mm": r}, collider="muon-collider")
    with pytest.raises(ValueError):
        Design(**{**base, "hit_resolution_um": 8.0}, collider="muon-collider")
    with pytest.raises(ValueError, match="unknown collider"):
        Design(**base, collider="clic")


def test_maia_baseline_card_fills_the_double_layer(tmp_path):
    m = baseline("muon-collider")
    text = render_card(m, None, tmp_path / "card.tcl").read_text()
    assert "@@" not in text
    v = card_values(m)
    assert v == {"inner_radius_mm": "0.03", "material_x0_percent": "0.0001992999", "hit_resolution_um": "5e-06"}
    vxd0 = [l.split() for l in text.splitlines() if l.strip().startswith("1 VXDB0 ")]
    assert len(vxd0) == 2
    assert vxd0[0][4:7] == ["0.03", "0.0001992999", "0.0937"] and vxd0[0][10:12] == ["5e-06", "5e-06"]
    assert " ".join(vxd0[1][4:8]) == "[expr {0.03 + 0.00205}]"
    assert vxd0[1][8:10] == ["0.0001992999", "0.0937"]
    assert muon_collider.DOUBLE_LAYER_OFFSET_M == 0.00205


def test_maia_template_keeps_the_silicon_x0_used_for_the_conversion():
    lines = [l.split() for l in MAIA_TEMPLATE.read_text().splitlines() if "@@material_x0_percent@@" in l]
    assert lines
    for cols in lines:
        i = cols.index("@@material_x0_percent@@")
        assert float(cols[i + 1]) == muon_collider.SILICON_X0_M


def test_maia_template_is_built_by_its_script_and_self_contained():
    spec = importlib.util.spec_from_file_location("make_maia_card", REPO / "scripts" / "make_maia_card.py")
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    text = mod.build()
    assert MAIA_TEMPLATE.read_text() == text, "run scripts/make_maia_card.py"
    assert not re.search(r"^\s*source\s", text, re.M)
    assert "set B 5\n" in text and text.count("set Bz $B") == 3
    for gone in ("MomentumSmearing ChargedHadron", "MomentumSmearing ElectronMomentum",
                 "MomentumSmearing MuonMomentum"):
        assert gone not in text


def test_maia_card_works_with_the_common_random_number_edits(tmp_path):
    card = simulate.crn_card(render_card(baseline("muon-collider"), None, tmp_path / "c.tcl").read_text())
    assert "set ExecutionPath {\n    DetoptReseedEvent\n    ParticlePropagator" in card
    assert "module TrackCovarianceCRN TrackSmearing {" in card


def test_evaluate_runs_the_muon_collider_chain_with_its_card(tmp_path, monkeypatch):
    from detopt import analysis, fit, tagger
    seen = {}

    def fake_sim(card, run_dir, n_events, seed, names=None, workers=None, gen_dir=None, collider="fcc-ee"):
        seen["card"], seen["collider"] = Path(card).read_text(), collider
        return []
    monkeypatch.setattr(simulate, "simulate", fake_sim)
    monkeypatch.setattr(analysis, "make_ntuples", lambda *a: [])
    monkeypatch.setattr(tagger, "train_and_apply", lambda *a: [])
    monkeypatch.setattr(analysis, "make_histograms", lambda *a: None)
    monkeypatch.setattr(fit, "expected_uncertainty",
                        lambda *a: {"sigma_mu_hcc": 0.04, "sigma_mu_hbb": 0.003})
    m = baseline("muon-collider")
    result = evaluate(m, n_events=10, root=tmp_path)
    assert seen["collider"] == "muon-collider" and "1 VXDB0 " in seen["card"]
    assert result["sigma_mu_hbb"] == 0.003 and result["run_name"].startswith("mucoll_")


@pytest.mark.skipif(shutil.which("DelphesHepMC3") is None, reason="needs the Key4hep container (./run.sh)")
def test_delphes_reads_the_maia_geometry(tmp_path):
    import os

    import ROOT
    ROOT.gSystem.Load("libDelphes")
    ROOT.gInterpreter.AddIncludePath(os.path.join(os.environ["DELPHES_DIR"], "include"))
    ROOT.gInterpreter.Declare('#include "ExRootAnalysis/ExRootConfReader.h"')
    card = render_card(baseline("muon-collider"), None, tmp_path / "card.tcl")
    reader = ROOT.ExRootConfReader()
    reader.ReadFile(str(card))
    geo = str(reader.GetParam("TrackSmearing::DetectorGeometry").GetString())
    assert reader.GetParam("TrackSmearing::Bz").GetDouble() == 5.0
    vxd0 = [l.split() for l in geo.splitlines() if l.strip().startswith("1 VXDB0 ")]
    assert [float(c[4]) for c in vxd0] == [0.03, 0.03205]
