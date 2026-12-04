# detopt: what is a better vertex detector worth in physics?

detopt turns a vertex-detector design into the physics number the detector is built for.
Give it three numbers for the innermost layer:
- radius,
- material,
- hit resolution.

It returns the expected precision on the Higgs-to-charm coupling at a future collider:

```bash
./run.sh python -m detopt.evaluate --inner-radius-mm 13.7 --material-x0-percent 0.32978 --hit-resolution-um 3
#  -> result.json: sigma_mu_hcc = 0.0198  (1.98 % on the H→cc̄ signal strength, FCC-ee, IDEA)
```

It is a feasibility study for **physics-driven, automated detector optimisation**. It asks
whether design choices can be ranked by what they buy in a real measurement, and what that
costs in computing.

---

## Why

At a Higgs factory such as FCC-ee, the vertex detector is designed above all for **flavour
tagging**: telling b, c and light-quark jets apart from the tracks of long-lived hadrons.
H → cc̄ is the hardest hadronic Higgs decay to measure. It is the main route to the
charm Yukawa coupling, and it depends directly on how well the vertex detector measures
impact parameters.

The design levers pull against each other and against engineering limits:

| Lever | Better when | Limited by (IDEA) |
|---|---|---|
| Inner radius | smaller: shorter extrapolation to the vertex | beam pipe (11.7 mm) + 2 mm insertion clearance → 13.7 mm |
| Material per layer | thinner: less multiple scattering | sensor thickness, support, cooling; 0.075 % X₀ for curved ITS3-like sensors |
| Hit resolution | finer: more precise points | pixel pitch and power; ~5 µm today, < 2 µm demonstrated at 10–15 µm pitch |

Sources: `detopt/colliders/fcc_ee.py`.

Designs are usually compared on **track-level** figures of merit, such as the impact-parameter
resolution against momentum. These do not say which lever matters for the physics, or by how much:
- Is 1 mm of radius worth more than halving the material?
- Does a 2 µm sensor change the H → cc̄ result at all?

Answering that means running the whole chain for every design, from detector response to
flavour tagging to the fit, with the statistical noise under control. That is what detopt
does.

## How it works

```mermaid
flowchart LR
    D["Design<br/>(radius, material,<br/>resolution)"] --> C["Delphes card<br/>(templated IDEA or<br/>MAIA tracker)"]
    G[("Generator events<br/>made once, shared<br/>by all designs")] --> S
    C --> S["Fast simulation<br/>Delphes TrackCovariance<br/>+ common random numbers"]
    S --> T["Flavour tagger<br/>retrained for<br/>this design"]
    T --> A["Selection and<br/>tagger categories"]
    A --> F["Asimov fit<br/>σ(μ_cc), σ(μ_bb)<br/>+ MC-stat. error"]
    F --> R["result.json<br/>(cached: a design is<br/>never recomputed)"]
```

Four ideas make design differences of a few per cent measurable:

1. **The same events for every design.** Generator-level events are made once. A small Delphes
   plugin reseeds the smearing per event and per track, so two designs see the same particles
   with the same random numbers. Differences between designs then reflect the design, not the noise.
2. **A tagger per design.** A detector with better resolution is only an advantage if the
   tagger learns to use it, so a small Deep Sets tagger is retrained on each design's own simulation.
3. **The noise is measured.** Every result carries a Monte Carlo statistical error from a bootstrap.
   Seed repeats measure the scatter from simulation and tagger training.
4. **Two speeds.**
   - The full chain (`detopt.evaluate`) is the reference: minutes to hours per design.
   - An analytic, differentiable model of the track resolution (`difftracker/`, JAX) evaluates
     thousands of designs per second, with gradients. It is checked against Delphes and Geant4,
     and its predictions are tested on the full chain.

More detail: **[docs/how_it_works.md](docs/how_it_works.md)**.

## What we have learned so far

These numbers are for FCC-ee: ZH at 240 GeV, Z(νν)H + Z(ℓℓ)H, IDEA vertex detector,
statistical only. Status 2026-12-04.

| | Result |
|---|---|
| Baseline precision | σ(μ_cc) = **1.98 ± 0.03 %** (6 seeds, 500k events per sample). Per channel: Z(νν)H 2.30 % and Z(ℓℓ)H 4.03 %, against 1.74 % and 3.47 % in the FCC note, which uses a stronger tagger and classifier. |
| Each lever alone, baseline → best bound | 0.02–0.03 percentage points of σ(μ_cc), **1–1.6 % relative** (fit to 50 optimisation points). |
| Best design found | thinnest material and finest resolution at the baseline radius: **about 4 % better** than the baseline. |
| Track resolution → physics | σ(μ_cc) scales roughly as the impact-parameter resolution to the power **0.08–0.14**: halving the resolution gains only 5–10 %. |
| Noise floor | **1.5 %** per design point from seed to seed, mostly from retraining the tagger. Pairing designs by seed is needed to resolve the differences. |

The headline: **at FCC-ee the inner-layer design has a real but small effect on H → cc̄**, at
the per-cent level. It is comparable to the noise of a single full-chain evaluation. A study
that ranks designs therefore needs paired comparisons, several seeds, or a fast surrogate that
the full chain then checks.

**Muon collider (MAIA, 10 TeV).** The same machinery runs on the MAIA detector:
- Without beam-induced background it gives σ(μ_cc) = 1.53 % and σ(μ_bb) = 0.109 %.
- Without background, moving the first layer between 26 and 40 mm changes nothing measurable.
- With background, the hit density at 26 mm is 1.3–1.7× that at 30 mm. So at a muon collider
  the inner radius is set by the background, not by resolution.

See **[docs/muon_collider.md](docs/muon_collider.md)** and the cost study
**[docs/muon_collider_feasibility.md](docs/muon_collider_feasibility.md)**.

Where each number comes from: the baseline and noise floor from `$DETOPT_RUNS`; the lever and
best-design numbers from `_optimize/report.json`. Exponent 0.14 is the fit to the detopt scan
(`scripts/difftracker_physics_bridge.py`). 0.08 comes from full-chain checks of three
multi-layer upgrades, on branch `difftracker-validation`, not yet merged.

## Quick start

On NERSC Perlmutter (Key4hep runs in a container):

```bash
source setup.sh                                      # image, pinned Key4hep release, output paths
python -m pytest tests                               # pure-Python tests, < 2 min
./run.sh python -m detopt.generate --events-per-sample 100        # tiny shared sample, for testing
./run.sh bash delphes/build.sh                       # build the common-random-numbers plugin once
./run.sh python -m detopt.evaluate --inner-radius-mm 13.7 --material-x0-percent 0.32978 \
    --hit-resolution-um 3 --n-events 100             # one design, ~100 events: a smoke test
```

Real runs (100k–500k events per sample) go through Slurm (`slurm/`). Full setup, scans,
optimisation and conventions: **[docs/running.md](docs/running.md)**.

## Map of the repository

| Path | What it is |
|---|---|
| `detopt/` | the physics chain: `design.py` → `simulate.py` → `tagger.py` → `analysis.py` → `fit.py`, orchestrated by `evaluate.py`; `optimize.py` (Bayesian multi-objective) |
| `detopt/colliders/` | one file per collider: bounds with sources, baseline, card template |
| `difftracker/` | fast analytic, differentiable track-resolution model (JAX) |
| `cards/` | Delphes cards: IDEA and MAIA templates, Pythia settings ([cards/README.md](cards/README.md)) |
| `delphes/` | Delphes plugin for common random numbers across designs |
| `fullsim/` | Geant4 cross-checks and material scans |
| `scripts/` | scans, validation, plots |
| `slurm/`, `designs/` | batch jobs and the design lists they run |
| `paper/` | methods-paper draft on the differentiable optimisation |
| `docs/` | the documents below |

## Documentation

| Document | Read it for |
|---|---|
| [docs/how_it_works.md](docs/how_it_works.md) | the chain step by step, in plain terms |
| [docs/fcc_ee_analysis.md](docs/fcc_ee_analysis.md) | the H → cc̄ analysis and every deviation from the FCC note |
| [docs/fast_model.md](docs/fast_model.md) | the analytic model, its validation and sensitivities |
| [docs/muon_collider.md](docs/muon_collider.md) | the MAIA configuration and its analysis |
| [docs/muon_collider_feasibility.md](docs/muon_collider_feasibility.md) | what a muon collider optimisation with background would cost |
| [docs/running.md](docs/running.md) | setup, generation, Slurm, tests, optimisation, outputs |
