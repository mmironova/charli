"""Tagger: train/score split, determinism and the ROC helper.

The training test needs PyTorch (in the container): ./run.sh python -m pytest tests/test_tagger.py
"""

import time
from pathlib import Path

import numpy as np
import pytest

from detopt import tagger


def test_training_events_are_the_even_ones_and_are_never_scored():
    gen = np.arange(100)
    for sample in tagger.TRAINING_SAMPLES:
        mask = tagger.training_mask(sample, gen)
        assert mask.sum() == 50 and not mask[1::2].any()
    assert not tagger.training_mask("p8_ee_ZZ_ecm240", gen).any()
    assert tagger.ntuple_key(Path("run/ntuples/s/part_004_s1_nunu.root")) == "s/part_004_s1"


def test_training_samples_cover_every_class():
    assert set(tagger.TRAINING_SAMPLES.values()) == set(tagger.CLASSES)


def test_roc_of_separated_and_identical_scores():
    rng = np.random.default_rng(1)
    s, b = rng.normal(2, 1, 20000), rng.normal(0, 1, 20000)
    eff_s, eff_b = tagger.roc(s, b)
    assert tagger.mistag_at(eff_s, eff_b, 0.5) < 0.05
    eff_s, eff_b = tagger.roc(b, rng.normal(0, 1, 20000))
    assert abs(tagger.mistag_at(eff_s, eff_b, 0.5) - 0.5) < 0.03


def _toy(n, seed):
    """Toy jets: 'b' jets have large impact parameters, 'c' medium, light small."""
    rng = np.random.default_rng(seed)
    labels = rng.integers(0, 3, n)
    nf, nj = len(tagger.TRACK_FEATURES), len(tagger.JET_FEATURES)
    trk = rng.normal(0, 1, (n, tagger.N_TRACKS, nf)).astype(np.float32) * 0.01
    scale = np.array([0.3, 0.1, 0.01])[labels]
    trk[:, :, 0] = rng.normal(0, 1, (n, tagger.N_TRACKS)) * scale[:, None]
    trk[:, :, 2] = 0.01
    trk[:, :, 4] = trk[:, :, 0] / 0.01
    jet = np.zeros((n, nj), np.float32)
    jet[:, 0], jet[:, 1], jet[:, 3], jet[:, 4] = 60, 10, rng.integers(3, 20, n), 10
    return trk, jet, labels


torch = pytest.importorskip("torch")


def test_training_is_deterministic_learns_and_is_fast(monkeypatch):
    monkeypatch.setitem(tagger.HYPER, "epochs", 8)
    trk, jet, labels = _toy(8000, 1)
    start = time.monotonic()
    m1, n1, h1 = tagger.train(trk, jet, labels, seed=7)
    elapsed = time.monotonic() - start
    m2, n2, h2 = tagger.train(trk, jet, labels, seed=7)
    test_trk, test_jet, test_labels = _toy(3000, 2)
    s1, s2 = tagger.predict(m1, n1, test_trk, test_jet), tagger.predict(m2, n2, test_trk, test_jet)
    assert np.array_equal(s1, s2)
    assert np.allclose(s1.sum(1), 1, atol=1e-5)
    assert (s1.argmax(1) == test_labels).mean() > 0.8
    assert elapsed < 60


def test_purity_edges_sit_at_the_fixed_signal_efficiencies():
    rng = np.random.default_rng(3)
    n = 20000
    k = np.zeros((n, len(tagger.CLASSES)))
    c = tagger.CLASSES.index("C")
    k[:, c] = rng.uniform(1.0, 2.0, n)          # all C-led
    k[: n // 10, tagger.CLASSES.index("B")] = 2.5  # 10 % B-led: ignored for C edges
    edges = tagger.compute_purity_edges({"C": k, "G": k[:5]})
    f_low, f_high = tagger.PURITY_EFFICIENCIES["C"]
    led = k[k.argmax(1) == c, c]
    assert abs((led < edges["C"][0]).mean() - f_low) < 0.01
    assert abs((led > edges["C"][1]).mean() - f_high) < 0.01
    assert "G" not in edges  # too few events: analysis falls back to its default edges
