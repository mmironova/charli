# Muon collider (MAIA, 10 TeV) in detopt: feasibility summary

Status 2026-12-04. Every number in the **Measured** sections comes from a run we did; their tables
give the job or script. Numbers in the **Estimates** sections are derived or quoted, and their source
is given next to them.

## What ran (measured)

| Step | What | Job / script | Wall, CPUs |
|---|---|---|---|
| Software | mucoll-sim-ubuntu24 **v3.2** image, `run-mucoll.sh`; ddsim + digi/reco with 1+1 BIB files, 5 µ events | login node | 47 s, 1.3 GB RSS |
| Fast chain | Delphes TrackCovariance card from the k4geo MAIA_v0 tracker, 5 T (`cards/maia_template.tcl`) | `Design(..., collider="muon-collider")` | n/a |
| Cross sections | Whizard 3.1.5, νν̄H 845 fb, μμH 87.4 fb, qq̄νν̄, qq̄μμ, qq̄μν | 62420667 | 17 min, 6 CPUs |
| Generation | 100k kept events per sample, shared by all design points | 62491977 | 2 h 34 min, 32 CPUs |
| Baseline | σ(μ_Hcc) = 1.53 ± 0.03 %, σ(μ_Hbb) = 0.109 ± 0.001 % (no BIB; ± is MC stat.) | 62491979 | 12 min, 64 CPUs |
| Radius scan | first VXD layer at 26–40 mm, 7 radii, seeds 1–4 at 26 and 40 mm | 62599554 (13 tasks) | see below |
| BIB occupancy | SimHits of 101+101 BIB_v9 files (MAIA_v0), no reconstruction | `scripts/mucoll_bib_*.py` | 3 min, login node |

**Radius scan result.** Over 26–40 mm σ(μ_cc) ranges from 1.524 to 1.547 % and σ(μ_bb) from 0.1084
to 0.1088 %. The seed-to-seed standard deviation is 0.016 % (cc) and 0.0003 % (bb). Without BIB
the inner radius has no measurable effect. The four-seed means favour 26 mm over 40 mm by
0.026 ± 0.012 % in cc (about 2σ).

## Cost per design point, fast chain (measured)

12 points computed: mean 13.7 min (range 11.9–16.6 min) on 64 CPUs, which is **0.057 node-hours
(14.6 CPU-hours) per point**. This covers Delphes on 100k events × 5 samples, tagger retraining
and the fit. The generation is a one-off 0.32 node-hours shared by every point. qq̄μμ dominates it,
because its Whizard unweighting efficiency is only 0.05 %.

## Fast versus full simulation (measured, against published full simulation)

- **Tracks.** Delphes against the MAIA paper's no-BIB single-muon Geant4 resolutions (arXiv:2502.00181v1,
  Figs. 14a and 15a; 20k muons per range, `outputs/_maia_validation/resolution.json`):

  | Quantity | Range | Delphes / paper |
  |---|---|---|
  | σ(d0) | all p_T | 0.71–0.96 (Delphes better) |
  | σ(p_T)/p_T | below 1 TeV | 0.81–1.12 |
  | σ(p_T)/p_T | 1–5 TeV, 75–105° | 1.03 |
  | σ(p_T)/p_T | 1–5 TeV, other θ | 1.18–1.48 |

  We attribute the forward excess to the lever arm: TeV tracks below about 25° leave through the disks.
  The card was not tuned. The 2026-12-03 GRIDFIX change (a pseudo-layer that is now only 1 mm long
  and 0.18 mm in radius) was not re-validated.
- **Physics.** No full-simulation physics run of ours exists. Published comparisons are not
  like-for-like:

  | Channel | Ours (Delphes, no BIB) | Published |
  |---|---|---|
  | cc | 1.53 % | 3.6 %, Delphes, no overlay (Forslund–Meade, 2203.09425) |
  | bb | 0.109 % | 0.22 %, Delphes, no overlay (Forslund–Meade, 2203.09425) |
  | bb | 0.109 % | 0.25 %, full simulation with BIB (MUSIC, 2609.08392) |

  Our tagger has no fake or merged tracks, so these numbers are optimistic.

## Occupancy versus radius (measured, BIB only, no IPP)

| Layer | VXD 0 | VXD 1 | VXD 2 | VXD 4 | VXD 6 | IT 0 | IT 1 | IT 2 |
|---|---|---|---|---|---|---|---|---|
| r [mm] | 30.2 | 32.2 | 51.2 | 74.2 | 102.2 | 127 | 340 | 554 |
| SimHits/cm²/BX, all | 3070 | 2070 | 697 | 511 | 392 | 377 | 117 | 57 |
| in MAIA window | 410 ± 34 | 318 ± 26 | 134 ± 11 | 72 ± 7 | 35 ± 3 | 207 ± 11 | 39 ± 2 | 14.5 ± 0.8 |

- **Time window.** As in MAIAConfig: an overlay cut on t − |x|/c of ±0.18 ns, then the digitiser
  cut of [−0.09, 0.15] ns with 30 ps smearing. The inner tracker uses ±0.36 ns, then [−0.18, 0.30] ns
  with 60 ps smearing. Errors come from a bootstrap over files.
- **Normalisation (assumption).** 1 file = 1/1667 of one beam's BX (MAIAConfig default). The sample
  covers 6 % of a BX per beam.
- **Fit.** In the MAIA window the VXD barrel follows D = 389 · (R/30 mm)^−1.94 (χ² 2.0/3). The inner
  tracker sits on a separate curve, so density depends on each layer's material and z extent, not
  on radius alone.
- **Extrapolation to a moved layer.** Hits exist only at the simulated radii. A model with no
  material propagates the stored primaries (straight photons, e± on 5 T helices) and is fitted on
  the existing layers. It reproduces 30–51 mm and undershoots at 74 and 102 mm.

  | Radius, relative to 30 mm | Power law | Primary-flux model | Main driver |
  |---|---|---|---|
  | 40 mm | 0.58 × | 0.51 × | photons |
  | 26 mm | 1.33 × | 1.70 × | e± from the beam-pipe surface (24 mm): 47 % of hits at 26 mm |

  Neither result is good to better than about ±30 % at 26 mm. Neither includes the moved layer's
  own material or IPP.
- **Unresolved.** The MAIA paper quotes about 30000 hits/cm²/BX in the innermost layer (BIB + IPP,
  [−0.5, 15] ns). Ours, with no time cut at all, is 3070. The normalisation looks consistent: the
  sample is ~10 % of a BX in FLUKA, × 42 φ-rotations ≈ 4.2 BX over 6660 files, which gives about
  1590 files per BX (2609.12054 §2.1, whose ~100 GB per beam matches v9's 105.6 GB). That leaves missing IPP or a different hit definition. No
  public MAIA IPP sample exists; the only public pair file is for MuColl_v1 at 4 T.

## What a real optimisation would need (estimates)

| Item | Needed for | Cost estimate | Basis / source |
|---|---|---|---|
| Re-simulate the stored BIB primaries in the changed geometry (beam pipe and nozzle unchanged) | occupancy and fake hits at a moved layer | ≈ 13 ms per neutron, < 1 ms per γ or e±. One file (77k n + 51k γ) ≈ 17 CPU-min; one BX (3334 files) ≈ 950 CPU-h. ≈ 200 files per geometry (8 % stat. at VXD 0) ≈ 60 CPU-h, or < 3 CPU-h without neutrons (no in-window VXD hits from neutron primaries). | **Our timing**, ddsim FTFP_BERT_HP on the login node: 200 n, 500 γ, 200 e± from one file, on top of 60 s start-up. Larger timing runs were not allowed on the login node, so this is order-of-magnitude only. |
| New FLUKA BIB | any change to the beam pipe or nozzle | ≈ 10⁷ HS23·h per BX (134 s per decayed muon, O(10⁷) decays), ≈ 5×10³ Perlmutter node-hours. The existing ~10 % of a BX cost 10⁶ HS23·h. | arXiv:2609.12054 §1, §2.1 and fn. 1 (1.9×10³ HS23·h per node-hour). MAIA paper: "several weeks", up to 50 GB per BX |
| IPP sample for MAIA (5 T) | innermost layers, the steepest radial term | not estimated | no public sample (OSDF listing) |
| Digitisation with full BIB overlay, per signal event | reconstruction with overlay | ≈ 10 CPU-min and 1 GB per event for digitisation alone. Reading 3334 files ≈ 53 GB per event. | MuColl wiki, Fermilab 2024 BIB tutorial ("roughly 10 minutes per event"; older software and BIB samples, hardware not stated). File sizes: our OSDF listing |
| Tracking with full BIB | tagger inputs with fakes | CKF in ACTS is required: conformal tracking "takes weeks" per event. No verified per-event CKF time found. | arXiv:2203.07964 §5 |
| Full sim + digi + reco of physics samples | σ(μ) with BIB per design point | ≥ 10 CPU-min per event from digitisation alone. 5 samples × 10⁴ events ≈ 8×10³ CPU-h per design point, about 600 × the fast chain (14.6 CPU-h), before tracking and Geant4. | derived from the two rows above |

**Bottom line.** The fast chain is cheap and works, but without BIB it cannot rank inner radii,
because σ(μ) stays flat. Ranking a radius needs occupancy, for which a re-simulation of the stored
BIB primaries is affordable at tens of CPU-hours per geometry. It also needs IPP and the hit
normalisation confirmed with the sample producers. A physics optimisation with full overlay costs
about 10⁴ CPU-hours per point and is out of feasibility scope.
