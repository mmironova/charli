#!/bin/bash
# Four design points per whole CPU node (regular QOS), one per array task:
#
#   DETOPT_N_EVENTS=500000 sbatch --array=1-$(( (n + 3) / 4 )) slurm/evaluate_node.sh designs.txt
#
# Array task i runs lines 4i-3 .. 4i of designs.txt (same format as evaluate_array.sh) side
# by side, each as its own job step with 64 CPUs (a quarter node, as in the shared-QOS
# evaluate_array.sh jobs) and its own log, slurm-<job>_<task>-line<N>.out. A whole node is
# charged even when fewer than four lines are left, so keep batches a multiple of four.
# Whole nodes usually start much sooner than quarter-node shared jobs. Each design takes
# about 3.5 h at 500k events per sample.

#SBATCH --job-name=detopt-node
#SBATCH --qos=regular
#SBATCH --constraint=cpu
#SBATCH --nodes=1
#SBATCH --ntasks=4
#SBATCH --cpus-per-task=64
#SBATCH --time=07:00:00
#SBATCH --account=atlas
#SBATCH --output=slurm-%A_%a.out

set -euo pipefail

designs="$1"
cd "$SLURM_SUBMIT_DIR"
n_lines=$(grep -c . "$designs")
first=$(( 4 * SLURM_ARRAY_TASK_ID - 3 ))
last=$(( 4 * SLURM_ARRAY_TASK_ID < n_lines ? 4 * SLURM_ARRAY_TASK_ID : n_lines ))

pids=()
for line in $(seq "$first" "$last"); do
    log="slurm-${SLURM_ARRAY_JOB_ID}_${SLURM_ARRAY_TASK_ID}-line${line}.out"
    echo "line $line of $designs -> $log"
    # memory set per step: by default a step claims the whole node's and the others wait
    DETOPT_LINE="$line" srun --ntasks=1 --cpus-per-task=64 --mem=115G --exact --cpu-bind=cores \
        bash slurm/evaluate_array.sh "$designs" >"$log" 2>&1 &
    pids+=($!)
done

status=0
for i in "${!pids[@]}"; do
    if ! wait "${pids[$i]}"; then
        echo "line $(( first + i )) failed (see its log)" >&2
        status=1
    fi
done
exit "$status"
