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


# --- BIB proxy (muon collider) ---------------------------------------------------------------

def test_bib_proxy_leaves_existing_designs_alone_and_names_its_own_runs():
    plain = baseline("muon-collider")
    assert plain.bib_proxy == "" and "bib_proxy" not in plain.to_dict()
    proxied = [Design(**plain.parameters(), collider="muon-collider", bib_proxy=m)
               for m in muon_collider.BIB_PROXIES]
    assert len({plain.hash, *(d.hash for d in proxied)}) == 3
    for d in proxied:
        assert f"_bib-{d.bib_proxy}_" in d.run_name and Design(**d.to_dict()) == d


def test_bib_proxy_is_muon_collider_only_and_known_models_only():
    with pytest.raises(ValueError, match="muon-collider only"):
        Design(13.7, 0.33, 3.0, bib_proxy="powerlaw")
    with pytest.raises(ValueError, match="unknown bib_proxy"):
        Design(30.0, 0.2127, 5.0, collider="muon-collider", bib_proxy="flat")


def test_bib_density_ratio_is_one_at_the_baseline_and_follows_the_models():
    for model in muon_collider.BIB_PROXIES:
        assert muon_collider.bib_density_ratio(30.0, model) == pytest.approx(1.0)
        assert muon_collider.bib_density_ratio(26.0, model) > 1 > muon_collider.bib_density_ratio(40.0, model)
    assert muon_collider.bib_density_ratio(26.0, "powerlaw") == pytest.approx((26.165 / 30.165) ** -1.94)
    assert 1.4757 < muon_collider.bib_density_ratio(26.0, "flux") < 1.6990  # between its 26 and 27 mm points
    keep = muon_collider.bib_track_keep(30.0, "powerlaw")
    assert keep["barrel"] == pytest.approx(96.3 / 99.6) and keep["endcap"] == pytest.approx(70.5 / 89.7)


def _formula(card: str, module: str) -> str:
    return re.search(r"module Efficiency " + module + r" \{.*?set EfficiencyFormula \{(.*?)\}",
                     card, re.S).group(1)


def test_bib_proxy_drops_smeared_tracks_and_keeps_every_other_random_number(tmp_path):
    d = Design(26.0, 0.2127, 5.0, collider="muon-collider", bib_proxy="flux")
    plain = render_card(Design(26.0, 0.2127, 5.0, collider="muon-collider"), None, tmp_path / "a.tcl").read_text()
    card = render_card(d, None, tmp_path / "b.tcl").read_text()
    keep = muon_collider.bib_track_keep(26.0, "flux")
    loss = _formula(card, design_module.BIB_PROXY_MODULE)
    assert f"({keep['barrel']:.9g})" in loss and f"({keep['endcap']:.9g})" in loss
    assert "    TrackSmearing\n    BIBTrackLoss\n    DetoptReseedAfterBIB\n    ForwardMuonMomentumSmearing" in card
    assert re.search(r"module Merger TrackMerger \{.*?add InputArray BIBTrackLoss/tracks", card, re.S)
    # The reseed after the loss uses the tag TrackSmearing (TrackCovarianceCRN) uses after its tracks.
    assert f"kAfterTracks = {design_module.BIB_PROXY_RESEED_TAG};" in (REPO / "delphes" / "DetoptCRN.cc").read_text()
    # Nothing else changes: the same card once the proxy's lines are taken out.
    stripped = card.split("\n# detopt BIB proxy")[0]
    stripped = stripped.replace("    BIBTrackLoss\n    DetoptReseedAfterBIB\n", "").replace(
        "BIBTrackLoss/tracks", "TrackSmearing/tracks")
    assert stripped == plain
    crn = simulate.crn_card(card)
    assert "module TrackCovarianceCRN TrackSmearing {" in crn and "DetoptReseedEvent\n    ParticlePropagator" in crn


@pytest.mark.skipif(shutil.which("DelphesHepMC3") is None, reason="needs the Key4hep container (./run.sh)")
def test_delphes_evaluates_the_bib_proxy_efficiency(tmp_path):
    import os

    import ROOT
    ROOT.gSystem.Load("libDelphes")
    ROOT.gInterpreter.AddIncludePath(os.path.join(os.environ["DELPHES_DIR"], "include"))
    ROOT.gInterpreter.Declare('#include "ExRootAnalysis/ExRootConfReader.h"')
    ROOT.gInterpreter.Declare('#include "classes/DelphesFormula.h"')
    d = Design(26.0, 0.2127, 5.0, collider="muon-collider", bib_proxy="powerlaw")
    reader = ROOT.ExRootConfReader()
    reader.ReadFile(str(render_card(d, None, tmp_path / "card.tcl")))
    keep = muon_collider.bib_track_keep(26.0, "powerlaw")
    formula = ROOT.DelphesFormula()
    formula.Compile(str(reader.GetParam("BIBTrackLoss::EfficiencyFormula").GetString()))
    import math

    def energy(pt, theta_deg, m=muon_collider.PION_MASS_GEV):
        p = pt / math.sin(math.radians(theta_deg))
        return math.sqrt(p * p + m * m)
    # The barrel is decided by the momentum's polar angle (40-140 deg), whatever eta says.
    for theta, region in ((90, "barrel"), (41, "barrel"), (139, "barrel"), (39, "endcap"), (150, "endcap")):
        for pt in (0.6, 5.0, 500.0):
            assert formula.Eval(pt, 2.5, 0.0, energy(pt, theta)) == pytest.approx(keep[region]), (theta, pt)
    assert reader.GetParam("DetoptReseedAfterBIB::Tag").GetInt() == -2
