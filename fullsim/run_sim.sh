#!/bin/bash
# Full simulation (Geant4, ddsim) and Delphes of the single-muon sample for the designs in
# fullsim/designs.txt, on one CPU node. Run from the repo:
#
#   sbatch fullsim/run_sim.sh            # all designs
#
# Inputs:  $DETOPT_FULLSIM/muons.hepmc3 (fullsim/gun.py), geometries in
#          $DETOPT_FULLSIM/geo/<name>/ (fullsim/geometry.py).
# Outputs: $DETOPT_FULLSIM/sim/<name>/chunk_NN.edm4hep.root (CHUNK events each),
#          $DETOPT_FULLSIM/delphes/<name>.root (Delphes, the design's card) and
#          <name>_vtxwrap.root (the same card with the drift chamber as material only).
# Geant4 seeds depend on the chunk only, so every design gets the same seeds.

#SBATCH --job-name=detopt-fullsim
#SBATCH --qos=debug
#SBATCH --constraint=cpu
#SBATCH --nodes=1
#SBATCH --time=00:30:00
#SBATCH --account=atlas
#SBATCH --output=slurm-fullsim-%j.out

set -euo pipefail
cd "$SLURM_SUBMIT_DIR"
source ./setup.sh
W="${DETOPT_FULLSIM:-$SCRATCH/detopt-fullsim}"
CHUNK="${CHUNK:-250}"
n_events=$(grep -c "^E " "$W/muons.hepmc3")
n_chunks=$(( (n_events + CHUNK - 1) / CHUNK ))

while read -r name radius material resolution; do
    [ -z "$name" ] || [ "${name:0:1}" = "#" ] && continue
    compact="$W/geo/$name/FCCee/IDEA/compact/IDEA_o1_v03/IDEA_o1_v03_tracker.xml"
    mkdir -p "$W/sim/$name" "$W/delphes"
    for c in $(seq 0 $(( n_chunks - 1 ))); do
        out="$W/sim/$name/chunk_$(printf %02d "$c").edm4hep.root"
        [ -f "$out" ] && continue
        ./run.sh bash -c "cd $W/sim/$name && ddsim --compactFile $compact --inputFiles $W/muons.hepmc3 \
            --skipNEvents $(( c * CHUNK )) -N $CHUNK --random.seed $(( 1000 + c )) --filter.tracker edep0 \
            --outputFile ${out%.edm4hep.root}.tmp.edm4hep.root > $out.log 2>&1 && mv ${out%.edm4hep.root}.tmp.edm4hep.root $out" &
    done
    if [ ! -f "$W/delphes/$name.root" ]; then
        ./run.sh bash -c "python -c 'import sys; from pathlib import Path; from detopt.design import Design, render_card; \
render_card(Design(*map(float, sys.argv[1:4])), Path(\"cards/idea_template.tcl\"), Path(sys.argv[4]))' \
            $radius $material $resolution $W/delphes/$name.tcl && \
            DelphesHepMC3 $W/delphes/$name.tcl $W/delphes/$name.root $W/muons.hepmc3 > $W/delphes/$name.log 2>&1" &
    fi
    # the same card with the drift chamber as material only (no measurements): vertex + wrapper
    if [ ! -f "$W/delphes/${name}_vtxwrap.root" ]; then
        ./run.sh bash -c "while [ ! -s $W/delphes/$name.tcl ]; do sleep 1; done; \
            awk '\$2 == \"DCH\" && NF == 13 {\$8 = 0; \$11 = 0; \$13 = 0} {print}' $W/delphes/$name.tcl > $W/delphes/${name}_vtxwrap.tcl && \
            DelphesHepMC3 $W/delphes/${name}_vtxwrap.tcl $W/delphes/${name}_vtxwrap.root $W/muons.hepmc3 > $W/delphes/${name}_vtxwrap.log 2>&1" &
    fi
done < fullsim/designs.txt
wait
ls "$W"/sim/*/chunk_*.edm4hep.root | wc -l
