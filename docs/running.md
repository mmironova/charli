# Running detopt

Everything runs on NERSC Perlmutter. Key4hep cannot be sourced natively there, so anything that
needs it (Delphes, FCCAnalyses, ROOT with Key4hep, Whizard) runs in a container through
`./run.sh <command>`. Pure-Python code, the tests and the analytic model run without the
container.

## One-time setup

1. Check `ls /cvmfs/sw.hsf.org`. If it is missing, ask NERSC to mount it.
2. Pull the container image named in `setup.sh` with `shifterimg pull`.
3. Edit `setup.sh`:
   - pin `KEY4HEP_RELEASE` (currently 2026-04-08);
   - set `DETOPT_RUNS` to an output path outside the repo.

   Slurm jobs work in `DETOPT_SCRATCH_RUNS` (default `$SCRATCH/detopt-runs`) and copy summaries
   back to `DETOPT_RUNS`.
4. Nothing to do here: `cards/idea_template.tcl` is already the stock IDEA card with the innermost
   vertex layer templated (see `cards/README.md`).
5. Produce the shared generator-level events once, into `DETOPT_GEN` (default `$SCRATCH/detopt-gen`):
   - `sbatch slurm/generate.sh` for 100k events per sample;
   - `./run.sh python -m detopt.generate --events-per-sample 100` for tests only.

   Samples and cross-sections are in `detopt/samples.py`.
6. Build the Delphes plugin once:
   - `./run.sh bash delphes/build.sh` builds it into `DETOPT_DELPHES_PLUGIN`, outside the repo.
   - Rebuild after any change under `delphes/`; `simulate.py` refuses a stale build.
   - Why it is needed: plain Delphes draws all random numbers of a job from one stream, and its track
     smearing draws one per layer a track crosses. A design that changes which layers a track
     crosses shifts every later draw, and the innermost radius does this because the layer length is
     fixed. So two designs with the same seed would smear the same events independently.
   - What it does: the plugin (`delphes/DetoptCRN.h`) reseeds per event and, in the track smearing,
     per track, keyed on (job seed, event, track). It runs the stock `TrackCovariance` code one
     track at a time; the Key4hep release is unchanged.
7. For the analytic model only: `pip install -r requirements-fast.txt` (JAX), no container.

## Evaluating designs

One design, interactively (login nodes: about 100 events only):

```bash
./run.sh python -m detopt.evaluate --inner-radius-mm 13.7 --material-x0-percent 0.32978 \
    --hit-resolution-um 3 --n-events 100 [--seed N] [--collider muon-collider] [--beyond-baseline]
```

Many designs, through Slurm. A design file has one design per line:

```
<inner_radius_mm> <material_x0_percent> <hit_resolution_um> [seed=<N>] [beyond-baseline]
```

| Script | Use | Typical cost |
|---|---|---|
| `slurm/evaluate_array.sh designs.txt` | one design per array task, 64 CPUs on the shared QOS | FCC-ee: 0.65 h at 100k events per sample, ~3.2 h at 500k (`DETOPT_N_EVENTS=500000`, `--time=06:00:00`) |
| `slurm/evaluate_node.sh designs.txt` | four designs per whole node (regular QOS) | ~3.5 h per design at 500k; whole nodes often start sooner |
| `DETOPT_COLLIDER=muon-collider ... evaluate_array.sh designs/maia_*.txt` | muon collider designs | 0.057 node-hours (≈ 14 min on 64 CPUs) at 100k |

Example: `sbatch --array=1-10 slurm/evaluate_array.sh designs/scan.txt`. The header comments of
each script have the details.

## Outputs, run names and caching

- **Run directory.** Each design point gets `$DETOPT_RUNS/<run_name>/` with `result.json`,
  `design.json` and `card.tcl`. Bulky intermediate files stay in `$DETOPT_SCRATCH_RUNS`.
- **Run names.** Example: `r13.70mm_mat0.330pctX0_res3.00um_1f58ca`.
  - `_n500k` is added when the event count differs from the 100k default.
  - `_seed<N>` is added for repeats with another seed.
  - Muon collider runs start with `mucoll_`.
- **Caching.** `evaluate` returns the stored `result.json` if it matches the event count, seed
  and code versions, so a design point is never recomputed.
- **Contents of `result.json`:**
  - `sigma_mu_hcc` and, for the muon collider, `sigma_mu_hbb`;
  - the MC statistical error and the per-channel results;
  - the tagger description;
  - the cost per stage (`cost`: wall and CPU hours).
- **Seeds.** A seed sets the Delphes smearing and the tagger initialisation. The generator events
  are the same for all seeds and designs.

## Scans and noise

```bash
source /cvmfs/sft.cern.ch/lcg/views/LCG_106/x86_64-el9-gcc13-opt/setup.sh
PY=/cvmfs/sft.cern.ch/lcg/views/LCG_106/x86_64-el9-gcc13-opt/bin/python3
$PY scripts/scan.py write                 # designs/scan.txt: 7 points per parameter + baseline seeds 2..6
$PY scripts/scan.py submit [SBATCH ARGS]
$PY scripts/scan.py plot [OUT_DIR]        # plots and scan_summary.json from $DETOPT_RUNS
```

`scripts/noise_plots.py`, `scripts/crn_check.py` and `scripts/tagger_seed_test.py` take the noise
apart: simulation versus tagger retraining, and how much pairing designs by seed helps.

## Optimisation

`detopt/optimize.py` minimises σ(μ_cc) and, separately, one technology distance per parameter.
Each distance is 0 at the baseline and 1 at the aggressive bound: 12.5 mm, 0.075 % X₀, 2 µm. It uses
BoTorch (qLogNEHVI), with a Gaussian process for σ(μ_cc) that includes the seed-to-seed noise
from the scan. A 3×4×4 grid at the scan's values is the reference.

BoTorch is not in the Key4hep release. Install the pinned extras once into `$DETOPT_PYLIB`:

    ./run.sh pip install --no-deps --target "$DETOPT_PYLIB" -r requirements-optimize.txt

Run it as follows. Each step submits a batch and a follow-up step, and can be resumed at any time:

    slurm/optimize.sh bo
    slurm/optimize.sh grid
    ./run.sh python -m detopt.optimize status
    ./run.sh python -m detopt.optimize report
    python3 scripts/optimize_plots.py   # LCG view, plots into $DETOPT_RUNS/_optimize/plots

The campaign at 500k events per sample evaluated 50 designs (24 Bayesian-optimisation, 26 grid);
`$DETOPT_RUNS/_optimize/report.json` holds the Pareto front and the gain per parameter.

## Tests

```bash
python -m pytest tests                # pure Python; simulation tests skip, difftracker tests skip without JAX
./run.sh python -m pytest tests       # everything, needs the generator cache
```

Each stage of the chain has a test that runs in under a minute.

## Plots

Plotting scripts use ROOT from the LCG_106 view (`source .../LCG_106/.../setup.sh`, then
`python3`), not the Key4hep container.
