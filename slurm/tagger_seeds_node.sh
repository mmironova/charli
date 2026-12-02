#!/bin/bash
# Tagger-only noise: retrain the tagger of one existing run with other seeds (same events,
# same smearing; scripts/tagger_seed_test.py), four seeds per whole node side by side.
#
#   sbatch --array=1-2 slurm/tagger_seeds_node.sh BASE_RUN_DIR      # seeds 1-4, 5-8
#
# Array task i runs tagger seeds 4i-3 .. 4i. Seed 1 is the base run's own tagger seed, so
# it checks that retraining reproduces the base result. Results go to
# $DETOPT_RUNS/_noise/<base name>_tagseed<N>_v<tagger version>.json; per-seed logs to
# slurm-<job>_<task>-tagseed<N>.out. At 500k events per sample a seed takes ~1.5 h.

#SBATCH --job-name=detopt-tagseed
#SBATCH --qos=regular
#SBATCH --constraint=cpu
#SBATCH --nodes=1
#SBATCH --ntasks=4
#SBATCH --cpus-per-task=64
#SBATCH --time=04:00:00
#SBATCH --account=atlas
#SBATCH --output=slurm-%A_%a.out

set -euo pipefail
base="$1"
cd "$SLURM_SUBMIT_DIR"

pids=()
for seed in $(seq $(( 4 * SLURM_ARRAY_TASK_ID - 3 )) $(( 4 * SLURM_ARRAY_TASK_ID ))); do
    log="slurm-${SLURM_ARRAY_JOB_ID}_${SLURM_ARRAY_TASK_ID}-tagseed${seed}.out"
    echo "tagger seed $seed on $base -> $log"
    # memory set per step: by default a step claims the whole node's and the others wait
    srun --ntasks=1 --cpus-per-task=64 --mem=115G --exact --cpu-bind=cores \
        ./run.sh python scripts/tagger_seed_test.py "$base" "$seed" >"$log" 2>&1 &
    pids+=($!)
done

status=0
for pid in "${pids[@]}"; do
    wait "$pid" || status=1
done
exit "$status"
