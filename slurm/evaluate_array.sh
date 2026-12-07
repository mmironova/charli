#!/bin/bash
# One design point per array task.
#
#   sbatch --array=1-10 slurm/evaluate_array.sh designs.txt
#
# One design on a whole debug node (30 min limit, charged as a full node):
#   sbatch --qos=debug --time=00:30:00 --cpus-per-task=256 --array=1 slurm/evaluate_array.sh designs/baseline.txt
#
# designs.txt has one design per line:
#   <inner_radius_mm> <material_x0_percent> <hit_resolution_um> [seed=<N>] [beyond-baseline] [bib=<model>]
# seed (default 1, the seed of every design point) sets the Delphes smearing and tagger
# seeds; other seeds are repeats that measure the noise (run directory <name>_seed<N>).
# beyond-baseline allows a design outside design.BOUNDS (up to design.EXTENDED_BOUNDS),
# e.g. "12.5 0.3298 3 beyond-baseline".
# bib=powerlaw or bib=flux (muon collider only) adds the beam-induced background track-loss
# proxy of detopt/colliders/muon_collider.py (run directory ..._bib-<model>_<hash>).
#
# DETOPT_COLLIDER=muon-collider evaluates a muon collider (MAIA, 10 TeV) design instead
# (default fcc-ee), e.g. the MAIA baseline at the 10k-event samples:
#   DETOPT_COLLIDER=muon-collider DETOPT_N_EVENTS=10000 sbatch --array=1 slurm/evaluate_array.sh designs/maia_baseline.txt
#
# A design from scratch takes about 0.65 h on 64 CPUs at 100k events per sample (simulation
# ~17 min, ntuples ~5 min, tagger ~15 min, histograms and fit ~2 min), and scales about
# linearly with DETOPT_N_EVENTS (500k: ~3.2 h, so pass --time=06:00:00); a design with
# cached results takes seconds.

#SBATCH --job-name=detopt
#SBATCH --qos=shared
#SBATCH --constraint=cpu
#SBATCH --cpus-per-task=64
#SBATCH --time=03:00:00
#SBATCH --account=atlas
#SBATCH --output=slurm-%A_%a.out

set -euo pipefail

designs="$1"
line="${DETOPT_LINE:-$SLURM_ARRAY_TASK_ID}"  # DETOPT_LINE: set by evaluate_node.sh
read -r radius material resolution extra < <(sed -n "${line}p" "$designs")
flags=()
seed=1
bib=""
for token in ${extra:-}; do
    case "$token" in
        beyond-baseline) flags+=(--beyond-baseline) ;;
        seed=*) seed="${token#seed=}" ;;
        bib=*) bib="${token#bib=}"; flags+=(--bib-proxy "$bib") ;;
        *) echo "unknown column '$token' in $designs line $line" >&2; exit 1 ;;
    esac
done

cd "$SLURM_SUBMIT_DIR"
source ./setup.sh
n_events="${DETOPT_N_EVENTS:-100000}"
collider="${DETOPT_COLLIDER:-fcc-ee}"

# Work on scratch; $DETOPT_RUNS on CFS stays the durable record.
outputs="$DETOPT_RUNS"
work="${DETOPT_SCRATCH_RUNS:?SCRATCH is not set, so DETOPT_SCRATCH_RUNS is empty}"

name=$(./run.sh python -c \
    'import sys; from detopt.design import Design; from detopt.evaluate import run_name; print(run_name(Design(*map(float, sys.argv[1:4]), collider=sys.argv[6], bib_proxy=sys.argv[7]), int(sys.argv[4]), int(sys.argv[5])))' \
    "$radius" "$material" "$resolution" "$seed" "$n_events" "$collider" "$bib")
echo "design $radius $material $resolution seed $seed -> $name (work: $work/$name, outputs: $outputs/$name)"

# Never recompute: seed scratch with a result already kept on CFS, so evaluate
# returns it from cache (it still checks that n_events and seed match).
mkdir -p "$work/$name"
if [ -f "$outputs/$name/result.json" ] && [ ! -f "$work/$name/result.json" ]; then
    cp "$outputs/$name/result.json" "$work/$name/"
fi

DETOPT_RUNS="$work" ./run.sh python -m detopt.evaluate \
    --inner-radius-mm "$radius" \
    --material-x0-percent "$material" \
    --hit-resolution-um "$resolution" \
    --n-events "$n_events" \
    --seed "$seed" \
    --collider "$collider" \
    ${flags[@]+"${flags[@]}"}

# Copy the summary back to CFS. Bulky files (EDM4hep, ntuples, templates) stay on scratch.
mkdir -p "$outputs/$name"
for f in result.json design.json card.tcl hists/fit.json hists/summary.json sim/manifest.json; do
    if [ -f "$work/$name/$f" ]; then cp "$work/$name/$f" "$outputs/$name/$(basename "$f")"; fi
done
