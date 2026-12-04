#!/bin/bash
# Muon collider: integrate the five Whizard processes (detopt/whizard.py) at production
# iterations, one core each, and report their cross-sections (no events). A check before
# slurm/generate_mucoll.sh. Job 62420667 (2026-12-02): all converged except the old
# full-matrix-element single W (2.9 mub), since split into mnqq_lost (EPA) and mnqq_vis.
#
#   sbatch slurm/integrate_mucoll.sh
#
# Writes $SCRATCH/detopt-mucoll-xsec/<process>/whizard.log and cross_sections.json.

#SBATCH --job-name=detopt-mucoll-xsec
#SBATCH --qos=shared
#SBATCH --constraint=cpu
#SBATCH --cpus-per-task=6
#SBATCH --time=03:00:00
#SBATCH --account=atlas
#SBATCH --output=slurm-mucoll-xsec-%j.out

set -euo pipefail
cd "$SLURM_SUBMIT_DIR"
./run.sh bash -c 'export OMP_NUM_THREADS=1; python -m detopt.whizard "$SCRATCH/detopt-mucoll-xsec"'
