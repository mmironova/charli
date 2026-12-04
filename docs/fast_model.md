# The fast analytic model (difftracker)

The full chain needs minutes to hours per design and yields a single noisy number. To
explore many parameters at once (all five IDEA vertex layers, layouts, technology
trade-offs), the project also has an analytic, differentiable model of the track
resolution. It is fast enough for gradient-based optimisation. The full chain stays the
reference for σ(μ_cc): the model proposes designs and the chain checks them. This model is
also the subject of the methods paper in `paper/`.

`difftracker/` is a differentiable (JAX) version of the track-parameter covariance that
Delphes' `TrackCovariance` computes: optimal-fit resolution of (d0, φ0, curvature) from
the measurement errors and multiple scattering (Highland) of every barrel layer, exact
circle geometry and crossing angles, polar angle through path length. Each scatterer's
kicks (transverse, and longitudinal through the change of pT) are propagated exactly to
the later measurements, as in Delphes' `SolTrack`; the small-arc lever arm
(s_i - s_j) / cos(psi) underestimated sigma(d0) by 23 % at 1 GeV. It reads the
geometry straight from the card (`difftracker/idea_card.py`: 5 vertex layers, 112
drift-chamber layers, silicon wrapper, preshower, beam pipe and passive material), so
it uses the same detector as `detopt`. `idea_tracker(radius_mm, material_pct,
resolution_um)` is differentiable in the three design parameters. This transverse model
(`difftracker/model.py`) is the θ ≈ 90° limit of the full model below. Not included in either:
energy loss, hit inefficiency, pattern recognition.

It is the fast tier of the study: thousands of designs per second and gradients, for
parameters and layouts the physics chain cannot afford to scan; `detopt.evaluate`
stays the reference for σ(μ_cc). Nothing in `detopt` imports it.

    pip install -r requirements-fast.txt
    python -m pytest tests/test_difftracker.py          # 15 tests, ~20 s, skipped without JAX
    python scripts/difftracker_validation.py             # analytic vs Delphes vs Geant4 d0 resolution
    python scripts/difftracker_sensitivity.py            # gradients, exchange rates, analytic 1D scans

`difftracker_validation.py` overlays `$DETOPT_RUNS/_fullsim/d0_resolution.json`
(`fullsim/fit.py`) when it exists: Geant4 and Delphes widths and Delphes' own mean d0
error, for the designs in `fullsim/designs.txt`, θ averaged over the gun's 80–100°.
Outputs go to `$DETOPT_RUNS/_difftracker/`.

Validation (2026-12-03, `difftracker_validation.py`, 1000 muons per momentum, θ 80-100°, the
three designs of `fullsim/designs.txt`): the analytic σ(d0) equals Delphes' own mean `ErrorD0`
to 0.1 % at every momentum (1-50 GeV), for the full card and with the drift chamber as material
only. Geant4 widths (`fullsim/fit.py`) are 2-13 % larger than the analytic ones from 2 GeV
(1 GeV: vertex + wrapper only; the full-card fit fails there on drift-chamber hits). About 1-2 %
of that is the real geometry (k4geo vertex hits at 14.1, 24.2, 34.9, 131, 316 mm against the
card's 13.7, 23.7, 34.0, 141, 315 mm; 3-7 % of muons miss a layer); against the fit's own
expected error with the real hits (baseline) the Geant4 width is within ±5 % at 2-10 GeV,
3-9 % above it at 20 GeV, 9-13 % at 50 GeV and 8 % at 1 GeV (vertex + wrapper). At high p,
Geant4 hits scatter by 0.7-1.2 µm around the true trajectory and carry a constant 1.1 µm
offset (independent of p and φ), not yet understood. Energy loss is not a factor for d0:
about 1.5 MeV up to the drift chamber (0.15 % at 1 GeV).

Full model (`difftracker/full.py`): the five track parameters (d0, φ0, κ, z0, cot θ), every row
of the card's `DetectorGeometry` (barrels and disks, `idea_card.detector_from_card`), each measured
side with its stereo angle (vertex z, drift-chamber stereo layers, disk rφ and R), and both
scattering components, at any polar angle. It reproduces Delphes' own errors over μ and π,
0.5-50 GeV, θ = 10-90°, baseline and `bad` designs: d0, z0, φ0 and cot θ to 0.02 %, the curvature
to 0.01 % (median; up to 1.7 % where Delphes rescales its stored error to its smeared track).
`idea_detector(radius_mm, material_pct, resolution_um)` is its differentiable inner-layer design;
value and gradient over 256 tracks take 0.25 s on one core.

    ./run.sh python scripts/delphes_error_grid.py     # Delphes' errors, one particle per (p, θ) point (10 s)
    python scripts/difftracker_delphes_grid.py         # full model against them

Analytic sensitivities at the baseline (θ = 90°; elasticity = % change of σ(d0) per
% change of the parameter):

| p [GeV] | σ(d0) [µm] | radius | material | resolution | 1 mm inwards ≈ |
|---|---|---|---|---|---|
| 1 | 14.1 | 0.61 | 0.20 | 0.16 | −0.08 % X₀ or −0.86 µm |
| 10 | 2.95 | 0.23 | 0.04 | 0.30 | −0.12 % X₀ or −0.16 µm |
| 50 | 1.93 | 0.05 | 0.00 | 0.32 | −0.26 % X₀ or −0.03 µm |
