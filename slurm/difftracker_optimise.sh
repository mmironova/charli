#!/bin/bash
# difftracker five-layer optimisation tasks (scripts/difftracker_optimise.py), one core each,
# on a shared CPU allocation. Run from the repo:
#
#   sbatch slurm/difftracker_optimise.sh                 # every task not yet done
#   sbatch slurm/difftracker_optimise.sh --only NAME,... # some tasks
#
# Pure Python + JAX from the venv in $DETOPT_FAST_VENV (requirements-fast.txt), not the
# Key4hep container. Results: $DETOPT_RUNS/_difftracker/optimise/<task>.json (finished
# tasks are skipped, so the job can be resubmitted).

#SBATCH --job-name=difftracker-opt
#SBATCH --qos=shared
#SBATCH --constraint=cpu
#SBATCH --cpus-per-task=48
#SBATCH --time=01:00:00
#SBATCH --account=atlas
#SBATCH --output=slurm-difftracker-opt-%j.out

set -euo pipefail
cd "${SLURM_SUBMIT_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
source ./setup.sh
VENV="${DETOPT_FAST_VENV:-/global/cfs/cdirs/atlas/mironova/detector_opt/venv-fast}"
unset PYTHONPATH
"$VENV/bin/python" -s scripts/difftracker_optimise.py --workers "${SLURM_CPUS_PER_TASK:-48}" "$@"
