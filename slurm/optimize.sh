#!/bin/bash
# One optimisation step, run from the host (Slurm is not available in the container):
#
#   slurm/optimize.sh bo            # or grid; on a login node to start a campaign
#   slurm/optimize.sh bo --no-chain # one batch only
#
# Checks that the campaign's last batch has finished, writes the next batch
# (python -m detopt.optimize propose, in the container), submits it as an
# evaluate_node.sh job array (four designs per whole node), and submits itself again to run after that array
# (afterany), until the campaign is done. State: $DETOPT_RUNS/_optimize/<campaign>/.
# Keep DETOPT_N_EVENTS the same for the whole campaign (default 100000).
# DETOPT_EVAL_SBATCH: extra sbatch arguments for the evaluate_node.sh batches, e.g.
#   DETOPT_N_EVENTS=500000 slurm/optimize.sh bo
#   DETOPT_N_EVENTS=100000 DETOPT_EVAL_SBATCH="--time=02:00:00" slurm/optimize.sh bo
# (both are exported to the chained steps by sbatch).

#SBATCH --job-name=detopt-opt
#SBATCH --qos=shared
#SBATCH --constraint=cpu
#SBATCH --cpus-per-task=8
#SBATCH --time=01:00:00
#SBATCH --account=atlas
#SBATCH --output=slurm-opt-%j.out

set -euo pipefail
campaign="$1"
chain="${2:-}"
cd "${SLURM_SUBMIT_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
source ./setup.sh

state="$DETOPT_RUNS/_optimize/$campaign"
mkdir -p "$state"
if [ -f "$state/last_job" ] && squeue -h -j "$(cat "$state/last_job")" 2>/dev/null | grep -q .; then
    echo "$campaign: batch job $(cat "$state/last_job") is still running"
    exit 0
fi

out=$(./run.sh python -m detopt.optimize propose --campaign "$campaign" | tail -1)
if [ "$out" = DONE ]; then
    echo "$campaign: done"
    exit 0
fi
n=$(grep -c . "$out")
job=$(sbatch --parsable --array=1-$(( (n + 3) / 4 )) ${DETOPT_EVAL_SBATCH:-} slurm/evaluate_node.sh "$out")
echo "$job" > "$state/last_job"
echo "$campaign: submitted $out ($n designs) as job $job"
if [ "$chain" != "--no-chain" ]; then
    next=$(sbatch --parsable --dependency=afterany:"$job" slurm/optimize.sh "$campaign")
    echo "$campaign: next step is job $next"
fi
