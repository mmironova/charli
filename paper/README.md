# Methods paper: differentiable optimisation of the IDEA vertex detector

    make figures   # copy figures from $DETOPT_RUNS/_difftracker (made by ../scripts)
    make           # pdflatex + bibtex

| Figure / table | Made by |
|---|---|
| delphes_grid | `scripts/delphes_error_grid.py` (container) then `scripts/difftracker_delphes_grid.py` |
| validation | `scripts/difftracker_validation.py` (after the fullsim chain, `fullsim/`) |
| fronts, allocations, elasticities.tex (thin-film scan: thinfilm.pdf, not in the paper) | `scripts/difftracker_optimise.py` (Slurm: `slurm/difftracker_optimise.sh`) then `scripts/difftracker_fronts.py` |
| physics_bridge | `scripts/difftracker_physics_bridge.py` (reads the detopt scan's `result.json`) |

`references.bib`: INSPIRE BibTeX exports, unedited (see its header); add new entries from
INSPIRE the same way. `\tbc{}` marks provisional numbers, `\todo{}` missing text.
