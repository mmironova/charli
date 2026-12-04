# How detopt works

This page follows one design through the chain, step by step, and explains why each step is the
way it is. For the analysis details see [fcc_ee_analysis.md](fcc_ee_analysis.md). For commands see
[running.md](running.md).

## The question in one line

> design of the inner layer → how well tracks point back to the vertex → how well c jets are told
> apart from b and light jets → how precisely H → cc̄ is measured

Each arrow loses sensitivity. A 10 % better impact-parameter resolution does not mean a 10 %
better Higgs measurement. Finding out how much survives means running every step.

## 1. A design is three numbers

The design is the innermost barrel layer of the vertex detector. Every other layer stays as in the
stock detector description.

| Parameter | Physical meaning | FCC-ee IDEA: baseline (allowed range) | Muon collider MAIA: baseline (allowed range) |
|---|---|---|---|
| `inner_radius_mm` | distance of the layer from the beam | 13.7 mm (13.7–17.5; down to 12.5 "beyond baseline") | 30 mm (26–40) |
| `material_x0_percent` | thickness in radiation lengths: how much it scatters particles | 0.33 % X₀ (0.075–0.66) | 0.21 % X₀ per plane (0.075–0.35) |
| `hit_resolution_um` | precision of each measured point | 3 µm (2–6) | 5 µm (2–7.2) |

Each bound has a published source: engineering limits, demonstrated sensors, or FCC's official
detector variations. They are listed in `detopt/colliders/fcc_ee.py` and `muon_collider.py`.
`detopt/design.py` writes the three numbers into the detector geometry of a Delphes card.
Designs get a stable hash and a readable run name such as
`r13.70mm_mat0.330pctX0_res3.00um_1f58ca`.

## 2. Events are made once

The physics events (ZH signal with each Higgs decay, and the backgrounds) do not depend on the
detector. They are generated once and shared by every design:
- **FCC-ee:** FCC's official winter2023 samples.
- **Muon collider:** our own Whizard + Pythia 8 samples.

Producing them is the single most expensive step. It must also be identical for all designs, or
design differences would drown in sample-to-sample fluctuations.

## 3. Fast simulation, with the same dice for every design

Delphes' `TrackCovariance` module turns each generated charged particle into a reconstructed
track:
- It computes the track's error matrix from the layer positions, their resolutions and the
  multiple scattering in their material.
- It then smears the track with those errors.

This is where the design enters the physics.

Plain Delphes would give two designs *different* random smearing, even with the same seed: moving
a layer changes how many random numbers each track uses, and every later draw shifts. The
detopt plugin (`delphes/DetoptCRN.h`) reseeds the generator for each event and each track. Two
designs then smear each track with the same random numbers, and only the effect of the design
remains. This technique is called **common random numbers**, and it cuts the noise on design
differences by about a factor of 2.

## 4. A flavour tagger trained for this design

A better detector only helps if the tagger learns to use the sharper information. So every design
gets its own tagger, trained on its own simulation:
- **The network** is a small Deep Sets model. It looks at the tracks of a jet: their impact
  parameters and significances, energy fractions and angles to the jet axis.
- **The outputs** are five probabilities: b, c, light (uds), gluon and τ.
- **Training and analysis events are kept apart.** Training uses the even-numbered events and the
  analysis the odd-numbered ones, so no event is used for both.

The stock FCC tagger can be used for comparison (`DETOPT_TAGGER=stock`). It was trained on older
software and is out of distribution with today's simulation.

## 5. Selection and categories

The analysis follows the FCC note on hadronic Higgs decays, for Z(νν)H and Z(ℓℓ)H:
- Each event is reduced to two jets.
- Their tagger scores are summed and the event is sorted into B-, C-, light- or gluon-like
  categories, each in three purities.
- The purity boundaries are set per design at fixed efficiencies, so each design's tagger is used
  at the same operating points.

The categories turn tagging performance into separating power between H → cc̄, H → bb̄,
H → gg and the backgrounds.

## 6. The fit: one number, with its error bar

`detopt/fit.py` asks how precisely μ_cc could be measured if the data looked exactly like the
expectation. It fits the "Asimov" dataset with all signal strengths and background normalisations
free. For this linear Poisson problem the answer is exact and fast, from the Fisher matrix.

The templates come from a finite number of simulated events, so a bootstrap repeats the fit with
the events randomly reweighted. The spread of those fits is the **MC statistical error** on
σ(μ_cc). A second warning sign is also reported: the share of the information that comes from
bins with no background MC at all. A large share makes the result look better than it is.

## 7. Noise: the part that decides what can be learned

What we see at 500k events per sample, FCC-ee:

| Source | Size on σ(μ_cc) |
|---|---|
| MC statistics of the templates (bootstrap) | 0.7 % relative |
| Seed to seed (simulation + tagger retraining) | **1.5 % relative**, mostly from the tagger |
| Effect of one lever over its full range | 1–1.6 % relative |

Design effects are about the size of the noise of a single evaluation. So:
- results are compared in **pairs with the same seed**, with several seeds;
- **scans** fit trends through many points rather than comparing neighbours;
- a **fast model** (next section) predicts the trends, and the full chain tests the predictions.

## 8. The fast model and the bridge to physics

`difftracker/` computes the same track error matrix as Delphes, analytically and differentiably
(JAX). It agrees with Delphes to 0.02 % and with a Geant4 simulation of IDEA to 2–13 %.
- **Speed:** it evaluates thousands of designs per second, with gradients.
- **Scope:** it can optimise all 15 parameters of the five IDEA vertex layers at once, which the
  full chain could never scan.
- **Link to physics:** across the detopt designs, σ(μ_cc) scales as the impact-parameter
  resolution to a power of about 0.1. That exponent turns the fast model's resolution gains into
  expected physics gains, which the full chain then checks.

Details: [fast_model.md](fast_model.md).

## 9. Same machinery, different collider

`Design(..., collider="muon-collider")` runs the chain on the MAIA detector for a 10 TeV muon
collider. Muon decays upstream create beam-induced background that the FCC-ee case does not have,
and it changes the logic of the design. See [muon_collider.md](muon_collider.md).

## Glossary

| Term | Meaning |
|---|---|
| μ_cc, σ(μ_cc) | signal strength of H → cc̄ (1 in the Standard Model) and its expected uncertainty |
| impact parameter d0, z0 | how far a track misses the collision point, transverse and along the beam |
| X₀ | radiation length; material in % X₀ sets the multiple scattering |
| Asimov dataset | pseudo-data equal to the expectation; its fit gives the expected uncertainty |
| common random numbers (CRN) | same random draws for every design, so differences are not noise |
| seed | sets the Delphes smearing and the tagger initialisation for one evaluation |
| BIB | beam-induced background at a muon collider |
| elasticity | % change of an output per % change of an input |
