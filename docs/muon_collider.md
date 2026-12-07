# Muon collider (MAIA, 10 TeV)

A muon collider is a very different environment for a vertex detector. The Higgs is produced
mostly by WW fusion at √s = 10 TeV. Decays of the beam muons upstream fill the detector with
**beam-induced background (BIB)**: soft photons, neutrons and electrons arriving at every bunch
crossing. Shielding nozzles and precise hit timing are needed to suppress it. Adding the MAIA
detector concept as a second collider configuration tests whether detopt generalises. It also
asks what drives the inner-layer design when backgrounds, rather than resolution, may dominate.

Results so far:
- Without BIB, σ(μ_cc) = 1.53 % and σ(μ_bb) = 0.109 % in WW-fusion νν̄H (10 ab⁻¹).
- Without BIB, moving the first vertex layer between 26 and 40 mm changes neither number
  measurably.
- BIB hit densities, the cost of a real optimisation with BIB, and how that cost could be cut:
  [muon_collider_feasibility.md](muon_collider_feasibility.md).

A design is a `Design(..., collider="muon-collider")`: the same three parameters, applied to
the innermost MAIA vertex barrel layer (a double layer) of `cards/maia_template.tcl`
(Delphes muon collider card at 5 T with a `TrackCovariance` geometry built from k4geo MAIA_v0;
see `cards/README.md`). Baseline 30 mm, 0.2127 % X0 per plane, 5 µm; bounds and sources in
`detopt/colliders/muon_collider.py`. FCC-ee designs keep their hashes and run names.

`evaluate --collider muon-collider` returns `sigma_mu_hcc` and `sigma_mu_hbb` for WW-fusion
H → cc, bb at √s = 10 TeV, 10 ab⁻¹, no beam-induced background (statistical, Asimov):
- Samples (`samples.MUCOLL_SAMPLES`, `detopt/whizard.py`): Whizard 3.1.5 + Pythia 8, no ISR.
  νν̄H with H → bb, cc, gg, other (and light quarks, ττ for the tagger), ZZ-fusion μμH as extra
  signal, backgrounds qq̄νν̄, qq̄μν (single W: muon lost via EPA photons, muon visible via the full matrix element), qq̄μμ (no Higgs diagrams, M(qq̄) > 75 GeV). 100k kept
  events per sample (`DETOPT_N_EVENTS=100000`; the first round used 10k, far too few for the backgrounds); Higgs samples keep events whose Higgs decay products are in 7°–173°.
- Selection (`analysis.MUCOLL_CUTS`): no isolated lepton (p > 20 GeV), two exclusive Valencia
  jets (R = 0.5, β = γ = 1) in 10°–170° with pT > 40 GeV, 100 < m_jj < 150 GeV; categories
  from the retrained tagger, fit in m_jj. After Forslund & Meade (arXiv:2203.09425) and
  Andreetto et al. (arXiv:2609.08392).
- Comparison: Forslund & Meade (Delphes, no overlay) 3.6 % (cc, WW fusion) and 0.22 % (bb);
  MUSIC full simulation with overlay (arXiv:2609.08392) 0.25 % (bb), no cc result.
- Generation: `sbatch slurm/integrate_mucoll.sh` (cross-section check), then
  `sbatch slurm/generate_mucoll.sh`. Whizard always runs with `OMP_NUM_THREADS=1`.

Validation against the MAIA paper's no-BIB single-muon resolutions:
`scripts/maia_validation.py`, `scripts/plot_maia_validation.py`
(outputs in `$DETOPT_RUNS/_maia_validation/`). The muon collider software image
(`./run-mucoll.sh`) is needed only to rebuild the geometry (`fullsim/maia_material.py`)
and for Geant4 work on the BIB samples.

BIB proxy in the fast chain (feasibility estimate, not a simulation). Delphes has no BIB, so
without it the inner radius has no measurable effect. `--bib-proxy powerlaw|flux` (design-file
token `bib=powerlaw` or `bib=flux`) adds the one track-level BIB effect the MAIA paper reports:
- **Calibration.** Track efficiency at 30 mm, MAIA v1 Sec. V.1: barrel 99.6 → 96.3 %, endcap
  89.7 → 70.5 %, i.e. 3.3 % and 21 % of tracks lost. The same section finds the impact-parameter
  resolution "unaffected by the presence of BIB" (its d0 cores with and without BIB agree to
  1.00 ± 0.02), so the proxy does not smear.
- **Scaling with radius (assumption).** The whole loss scales with the in-window BIB hit density
  of the innermost layer, D(R)/D(30 mm), from the power-law fit or the primary-flux model of the
  BIB_v9 study. This is the largest radius dependence the proxy can have; a share of the loss
  from the fixed outer layers would not move.
- **In the card.** A Delphes `Efficiency` module after `TrackSmearing` drops smeared tracks,
  barrel and endcap split at 40° in the momentum's polar angle. It is followed by a reseed with
  the smearing's own after-tracks tag, so every kept track is smeared exactly as without the
  proxy, and designs with the same seed keep nested sets of tracks.
- **Not modelled.** Fake tracks, merged or wrong hits, and IPP.
- At 26 / 30 / 40 mm it keeps 95.6 / 96.7 / 98.1 % of barrel tracks and 71.8 / 78.6 / 87.7 %
  of endcap tracks (power law; the flux model gives 94.5 % and 64.5 % at 26 mm).
- Runs are named `..._bib-<model>_<hash>`; designs without the proxy keep their names.
  Design list: `designs/maia_bib_proxy.txt`.

Further scripts:

| Script | Makes |
|---|---|
| `scripts/mucoll_analysis_plots.py <run dir>` | cut flow, m_jj per category, tagger ROC and scores, results against published numbers |
| `scripts/mucoll_radius_scan_plot.py` | σ(μ_cc), σ(μ_bb) against the first-layer radius (`designs/maia_radius_scan.txt`) |
| `scripts/mucoll_bib_hit_density.py <BIB dir>` | BIB SimHit density per layer and fit against radius |
| `scripts/mucoll_bib_primary_flux.py <BIB dir>` | primary-particle flux through any radius (the extrapolation model) |
| `scripts/mucoll_bib_hit_density_plot.py` | the two BIB density plots and `extrapolation_model.json` |
| `scripts/mucoll_bib_proxy_compare.py [OUT_JSON]` | runs with and without the BIB proxy, paired by seed (`designs/maia_bib_proxy.txt`) |
| `scripts/mucoll_bib_proxy_plot.py` | σ(μ_cc), σ(μ_bb) against radius with and without the BIB proxy (`$DETOPT_RUNS/mucoll_bib_proxy/`) |

The BIB scripts read the public BIB_v9 files (MAIA_v0, on OSDF: `osdf-director.osg-htc.org/ospool/uc-shared/public/futurecolliders/gregorypenn/BIB_v9/`) and use the MAIAConfig convention of 1667 files per beam = one bunch crossing.
