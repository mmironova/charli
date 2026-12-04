#!/bin/bash
# Muon collider (10 TeV, MAIA): generate the shared generator-level events once
# (samples.MUCOLL_SAMPLES: Whizard + Pythia 8, 10000 kept events per sample by default).
# Each Whizard run is single-threaded (OMP_NUM_THREADS=1); chunks run side by side.
#
#   sbatch slurm/generate_mucoll.sh
#   DETOPT_N_EVENTS=2000 sbatch slurm/generate_mucoll.sh
#
# Writes to $DETOPT_GEN (scratch); safe to resubmit, it only adds what is missing.

#SBATCH --job-name=detopt-mucoll-gen
#SBATCH --qos=shared
#SBATCH --constraint=cpu
#SBATCH --cpus-per-task=16
#SBATCH --time=03:00:00
#SBATCH --account=atlas
#SBATCH --output=slurm-mucoll-gen-%j.out

set -euo pipefail
cd "$SLURM_SUBMIT_DIR"
./run.sh bash -c "export OMP_NUM_THREADS=1; python -m detopt.generate --collider muon-collider \
    --events-per-sample ${DETOPT_N_EVENTS:-10000} --workers $SLURM_CPUS_PER_TASK $*"
