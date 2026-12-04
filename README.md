# detopt

Feasibility study for physics-driven detector optimization.

One command turns a detector design into a physics number:

```
./run.sh python -m detopt.evaluate --inner-radius-mm 13.7 --material-x0-percent 0.3 --hit-resolution-um 3
```

It returns the expected uncertainty on the H→cc signal strength in ZH at FCC-ee,
for an IDEA-like vertex detector described by three parameters.
The stock IDEA baseline is 13.7 mm, 0.32978 % X0 (0.309 mm of silicon) and 3 µm
(`detopt.design.BASELINE`); allowed ranges and their sources are in `detopt/design.py`.
Designs outside those ranges but inside `EXTENDED_BOUNDS` (inner radius down to 12.5 mm)
run only with `--beyond-baseline` and are labelled `"beyond_baseline": true` in `result.json`.

## Chain

| Stage | Module | Status |
|---|---|---|
| Design → Delphes card | `detopt/design.py` | working, tested |
| Generator-level events, made once for all designs | `detopt/generate.py`, `detopt/samples.py` | working |
| Generator files → Delphes → EDM4hep | `detopt/simulate.py`, `delphes/` | working, tested; common random numbers across designs via a small Delphes plugin |
| Tagger, retrained per design | `detopt/tagger.py` | working, tested (Deep Sets, b/c/uds/g/τ, CPU); stock FCC model optional |
| Selection → categories → fit inputs | `detopt/analysis.py` | working, tested |
| Fit inputs → σ(μ_cc) and its MC statistical error | `detopt/fit.py` | working, tested |
| Orchestration and caching | `detopt/evaluate.py` | working, tested |
| 1D scans and seed repeats | `scripts/scan.py` | working; first scan running |
| Fast analytic d0/pT resolution of the whole IDEA tracker, differentiable (JAX) | `difftracker/`, `scripts/difftracker_*.py` | working, tested; matches Delphes' own d0 error to 0.1 %, Geant4 within 2-13 % (see below) |
| Multi-objective optimisation and grid reference | `detopt/optimize.py`, `slurm/optimize.sh`, `scripts/optimize_plots.py` | working, tested on an analytic stand-in; not yet run |

Each stub raises `NotImplementedError` with a note on what to build.

## Analysis and fit

Reference: A. Del Vecchio, J. Eysermans, L. Gouskos, G. Iakovidis, A. Maloizel,
G. Marchiori, M. Selvaggi, "Measurement of Higgs boson hadronic decays at FCC-ee",
FCC note, 31 March 2025, doi:10.17181/9pr7y-3v657 (FCC Feasibility Study Ref. [64]).
Z(ℓℓ)H follows its Section 5, Z(νν)H its analysis II (Section 7). Its expected
precision on μ_cc at 10.8 ab⁻¹ (statistical only): νν analysis II 1.74% without
and 2.27% with MC-statistics uncertainties (Table 14); ℓℓ 3.47% (Table 5).

`fit.py` returns `sigma_mu_hcc` (Asimov, Fisher matrix, all signal strengths and
background normalisations free, no systematics, no MC-statistics nuisance
parameters) and `sigma_mu_hcc_mcstat` (spread over Poisson-bootstrap replicas of
the MC events). `info_share_without_background_mc` is the share of the μ_cc
information from bins without any background MC; when it is large, σ(μ_cc) is
optimistic in a way the bootstrap cannot show.

Deviations from the note:

1. Tagger: our own Deep Sets tagger (`detopt/tagger.py`), retrained per design on that
   design's simulation, with b, c, uds, g and τ outputs; the note uses ParticleNet-IDEA
   (7 classes: u, d and s separate). The stock FCC model (`IDEA_240_dolores_12_04_2023`) is available with
   `DETOPT_TAGGER=stock`, but it was trained on 2023 software: today's Delphes gives
   about 3x worse z0 resolution with the same card, and FCCAnalyses 0.12 misreads the
   time of flight, so its inputs are out of distribution (gluons look like b/c jets).
   Both use our MC primary vertex (FCCAnalyses looks for generator status 21, which
   Whizard samples do not have). The tagger trains on even-numbered generator events of
   Z(νν)H with H → bb, cc, gg, ss, uu, dd, ττ; these events are not used in the analysis.
   (A first b/c/light version gave a worse σ(μ_cc), 2.73%: without a τ class, τ jets
   from W → τν entered the C-like categories, and without a g class H → gg, WW, ZZ and
   ττ were degenerate in Z(ℓℓ)H.)
2. Categories: from summed tagger scores (note Section 7.1.2, Table 13) in both
   channels: B/C/Q/G-like for our tagger (Q = uds), B/C/S/G-like for the stock one;
   events whose largest summed score is τ (or u, d for the stock tagger) are not
   categorised. The stock tagger uses the note's purity edges. Our tagger's scores are
   sharper, so the same edges would select different purities (and let more real charm
   from W → cs into C-high); its edges are set per design at fixed signal efficiencies
   (`tagger.PURITY_EFFICIENCIES`: the low/mid/high split of true-flavour events that the
   note's edges give the stock tagger at our baseline, 10/58/32 % for b and 18/64/18 %
   for c; uds and g use the c split because the stock tagger is mismatched for them).
   The edges come from the tagger's training events, which never enter the fit. The note's Z(ℓℓ)H analysis uses a neural-network
   classifier with kinematics and θℓℓ and 7 Higgs + 3 background categories.
3. Z(νν)H cuts: analysis II does not give its "kinematics & d_ij" cuts, so analysis I's
   jet cuts are used as in its cutflow (Table 8: 15 < E_j1 < 105, 10 < E_j2 < 70 GeV,
   |cos(φ_j1 − φ_j2)| < 0.999; the text of Section 6.1 instead says 45–105 / 20–70 GeV,
   a constituent-count cut, and cos without the absolute value), plus |cos θ_jj| < 0.85
   and the fit window 40 < m_rec < 145, 60 < m_jj < 150 GeV. Analysis II's lepton veto ("more than two leptons with
   p > 20 GeV") is read as at least one lepton with 20 < p < 100 GeV (orthogonal to ℓℓ).
4. H → ss̄ is not fitted: it stays in the inclusive ZH samples with H → γγ, Zγ, μμ, ...
   as a fixed "H_other" process (SM yield). H → bb, cc, gg events in the inclusive
   samples are removed with the MC truth (dedicated samples cover them).
5. Samples: Z(uu/dd)H with H → bb, cc, gg only (the note's qqH background has all
   Z → qq and all Higgs decays); ZZ and WW are decay-filtered at generation
   (ZZ → qq + ℓℓ/ττ/νν, WW → qq + ℓν), so e.g. ZZ → ℓℓττ is missing from the ℓℓ
   background. Z/γ*→qq and WW have extra samples generated with a truth-level missing-momentum
   filter (`samples.MISSING_FILTER`, efficiency ≈ 2.4% for Z→qq, 39% for WW → qqℓν;
   4x the events for WW); they replace the events of the inclusive samples that pass the filter (`summary.json` checks how many selected events
   of each process fail the filter).
6. MC statistics: 100k events per sample, against tens to hundreds of millions for the
   note's backgrounds. Same binning as the note (ℓℓ: m_recoil 120–140 GeV in 0.25 GeV
   bins; νν: m_rec × m_jj in 5 × 1 GeV bins); to be coarsened if the MC error or the
   share of information without background MC is large.
7. Fit: Fisher matrix in numpy instead of Combine (identical for the Asimov dataset);
   backgrounds float freely (analysis II used 5% log-normal constraints); MC statistics
   reported as a separate error, not as nuisance parameters, so compare with 1.74%.
8. Scope: 240 GeV only; no Z(qq)H channel; ZH and WW fusion not separated.
9. Detector: stock IDEA card (inner layer 13.7 mm, 0.33% X0) instead of the note's
   winter2023 card (12 mm, 0.30% X0).

## Muon collider (MAIA), feasibility

A design is a `Design(..., collider="muon-collider")`: the same three parameters, applied to
the innermost MAIA vertex barrel layer (a double layer) of `cards/maia_template.tcl`
(Delphes muon collider card at 5 T with a `TrackCovariance` geometry built from k4geo MAIA_v0;
see `cards/README.md`). Baseline 30 mm, 0.2127 % X0 per plane, 5 µm; bounds and sources in
`detopt/colliders/muon_collider.py`. FCC-ee designs keep their hashes and run names.

`evaluate --collider muon-collider` returns `sigma_mu_hcc` and `sigma_mu_hbb` for WW-fusion
H → cc, bb at √s = 10 TeV, 10 ab⁻¹, no beam-induced background (statistical, Asimov):
- Samples (`samples.MUCOLL_SAMPLES`, `detopt/whizard.py`): Whizard 3.1.5 + Pythia 8, no ISR.
  νν̄H with H → bb, cc, gg, other (and light quarks, ττ for the tagger), ZZ-fusion μμH as extra
  signal, backgrounds qq̄νν̄, qq̄μν (single W: muon lost via EPA photons, muon visible via the full matrix element), qq̄μμ (no Higgs diagrams, M(qq̄) > 75 GeV). 10k kept
  events per sample; Higgs samples keep events whose Higgs decay products are in 7°–173°.
- Selection (`analysis.MUCOLL_CUTS`): no isolated lepton (p > 20 GeV), two exclusive Valencia
  jets (R = 0.5, β = γ = 1) in 10°–170° with pT > 40 GeV, 100 < m_jj < 150 GeV; categories
  from the retrained tagger, fit in m_jj. After Forslund & Meade (arXiv:2203.09425) and
  Andreetto et al. (arXiv:2609.08392).
- Comparison: Forslund & Meade (Delphes, no overlay) 3.6 % (cc, WW fusion) and 0.22 % (bb);
  MUSIC full simulation with overlay (arXiv:2609.08392) 0.25 % (bb), no cc result.
- Generation: `sbatch slurm/integrate_mucoll.sh` (cross-section check), then
  `sbatch slurm/generate_mucoll.sh`. Whizard always runs with `OMP_NUM_THREADS=1`.

Validation against the MAIA paper's no-BIB single-muon resolutions:
`scripts/maia_validation.py`, `scripts/plot_maia_validation.py`
(outputs in `$DETOPT_RUNS/_maia_validation/`). The muon collider software image
(`./run-mucoll.sh`) is needed only to rebuild the geometry (`fullsim/maia_material.py`).

## Setup on Perlmutter

1. Check `ls /cvmfs/sw.hsf.org`. If it is missing, ask NERSC to mount it.
2. Pull the container image named in `setup.sh` with `shifterimg pull`.
3. Edit `setup.sh`: pin `KEY4HEP_RELEASE`, set `DETOPT_RUNS` to an output path outside the repo. Slurm jobs work in `DETOPT_SCRATCH_RUNS` (default `$SCRATCH/detopt-runs`) and copy summaries back to `DETOPT_RUNS`.
4. Done: `cards/idea_template.tcl` is the stock IDEA card with the innermost vertex layer templated (see `cards/README.md`).
5. Produce the shared generator-level events once (into `DETOPT_GEN`, default `$SCRATCH/detopt-gen`):
   `sbatch slurm/generate.sh` (100k events per sample), or for tests only
   `./run.sh python -m detopt.generate --events-per-sample 100`.
   Samples and cross-sections are in `detopt/samples.py`.
6. Build the Delphes plugin once (and after any change under `delphes/`; `simulate.py` refuses a stale build):
   `./run.sh bash delphes/build.sh` (into `DETOPT_DELPHES_PLUGIN`, outside the repo).
   Plain Delphes draws all random numbers of a job from one stream, and its track smearing draws one
   per layer a track crosses. A design that changes which layers a track crosses (the innermost radius
   does, since the layer length is fixed) shifts every later draw, so two designs with the same seed
   smeared the same events independently. The plugin (`delphes/DetoptCRN.h`) reseeds per event and,
   in the track smearing, per track, keyed on (job seed, event, track). It runs the stock
   `TrackCovariance` code one track at a time; the Key4hep release is unchanged.

`run.sh` and the Slurm script have not been run on Perlmutter yet.

## Tests

```
python -m pytest tests                # pure Python; simulation tests skip
./run.sh python -m pytest tests       # everything, needs the generator cache
```

These need only Python, not Key4hep.

## Optimisation

`detopt/optimize.py` minimises σ(μ_cc) and, separately, one technology distance per
parameter (0 at the baseline, 1 at the aggressive bound: 12.5 mm, 0.075% X₀, 2 µm), with
BoTorch (qLogNEHVI, a Gaussian process for σ(μ_cc) with the seed-to-seed noise from the
scan). A 3×4×4 grid at the scan's values is the reference. BoTorch is not in the Key4hep
release; install the pinned extras once into `$DETOPT_PYLIB`:

    ./run.sh pip install --no-deps --target "$DETOPT_PYLIB" -r requirements-optimize.txt

Run (each step submits a batch and a follow-up step; resumable at any time):

    slurm/optimize.sh bo
    slurm/optimize.sh grid
    ./run.sh python -m detopt.optimize status
    ./run.sh python -m detopt.optimize report
    python3 scripts/optimize_plots.py   # LCG view, plots into $DETOPT_RUNS/_optimize/plots

## Fast analytic model (difftracker)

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
