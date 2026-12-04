# The FCC-ee H → cc̄ analysis

The physics number detopt returns for FCC-ee is the expected statistical uncertainty on the
H → cc̄ signal strength μ_cc in ZH production at √s = 240 GeV. It combines the Z(νν)H and
Z(ℓℓ)H channels and follows the FCC note on hadronic Higgs decays as closely as a
per-design, retrained setup allows. This page is the reference for that analysis and for every
place where it deviates from the note.

Code: `detopt/analysis.py` (selection, categories), `detopt/tagger.py`, `detopt/fit.py`,
`detopt/samples.py`. For the overall chain see [how_it_works.md](how_it_works.md).

Reference: A. Del Vecchio, J. Eysermans, L. Gouskos, G. Iakovidis, A. Maloizel,
G. Marchiori, M. Selvaggi, "Measurement of Higgs boson hadronic decays at FCC-ee",
FCC note, 31 March 2025, doi:10.17181/9pr7y-3v657 (FCC Feasibility Study Ref. [64]).
Z(ℓℓ)H follows its Section 5, Z(νν)H its analysis II (Section 7). Its expected
precision on μ_cc at 10.8 ab⁻¹ (statistical only): νν analysis II 1.74% without
and 2.27% with MC-statistics uncertainties (Table 14); ℓℓ 3.47% (Table 5).

`fit.py` returns `sigma_mu_hcc` (Asimov, Fisher matrix, all signal strengths and
background normalisations free, no systematics, no MC-statistics nuisance
parameters) and `sigma_mu_hcc_mcstat` (spread over Poisson-bootstrap replicas of
the MC events). `info_share_without_background_mc` is the share of the μ_cc
information from bins without any background MC; when it is large, σ(μ_cc) is
optimistic in a way the bootstrap cannot show.

Deviations from the note:

1. Tagger: our own Deep Sets tagger (`detopt/tagger.py`), retrained per design on that
   design's simulation, with b, c, uds, g and τ outputs; the note uses ParticleNet-IDEA
   (7 classes: u, d and s separate). The stock FCC model (`IDEA_240_dolores_12_04_2023`) is available with
   `DETOPT_TAGGER=stock`, but it was trained on 2023 software: today's Delphes gives
   about 3x worse z0 resolution with the same card, and FCCAnalyses 0.12 misreads the
   time of flight, so its inputs are out of distribution (gluons look like b/c jets).
   Both use our MC primary vertex (FCCAnalyses looks for generator status 21, which
   Whizard samples do not have). The tagger trains on even-numbered generator events of
   Z(νν)H with H → bb, cc, gg, ss, uu, dd, ττ; these events are not used in the analysis.
   (A first b/c/light version gave a worse σ(μ_cc), 2.73%: without a τ class, τ jets
   from W → τν entered the C-like categories, and without a g class H → gg, WW, ZZ and
   ττ were degenerate in Z(ℓℓ)H.)
2. Categories: from summed tagger scores (note Section 7.1.2, Table 13) in both
   channels: B/C/Q/G-like for our tagger (Q = uds), B/C/S/G-like for the stock one;
   events whose largest summed score is τ (or u, d for the stock tagger) are not
   categorised. The stock tagger uses the note's purity edges. Our tagger's scores are
   sharper, so the same edges would select different purities (and let more real charm
   from W → cs into C-high); its edges are set per design at fixed signal efficiencies
   (`tagger.PURITY_EFFICIENCIES`: the low/mid/high split of true-flavour events that the
   note's edges give the stock tagger at our baseline, 10/58/32 % for b and 18/64/18 %
   for c; uds and g use the c split because the stock tagger is mismatched for them).
   The edges come from the tagger's training events, which never enter the fit. The note's Z(ℓℓ)H analysis uses a neural-network
   classifier with kinematics and θℓℓ and 7 Higgs + 3 background categories.
3. Z(νν)H cuts: analysis II does not give its "kinematics & d_ij" cuts, so analysis I's
   jet cuts are used as in its cutflow (Table 8: 15 < E_j1 < 105, 10 < E_j2 < 70 GeV,
   |cos(φ_j1 − φ_j2)| < 0.999; the text of Section 6.1 instead says 45–105 / 20–70 GeV,
   a constituent-count cut, and cos without the absolute value), plus |cos θ_jj| < 0.85
   and the fit window 40 < m_rec < 145, 60 < m_jj < 150 GeV. Analysis II's lepton veto ("more than two leptons with
   p > 20 GeV") is read as at least one lepton with 20 < p < 100 GeV (orthogonal to ℓℓ).
4. H → ss̄ is not fitted: it stays in the inclusive ZH samples with H → γγ, Zγ, μμ, ...
   as a fixed "H_other" process (SM yield). H → bb, cc, gg events in the inclusive
   samples are removed with the MC truth (dedicated samples cover them).
5. Samples: Z(uu/dd)H with H → bb, cc, gg only (the note's qqH background has all
   Z → qq and all Higgs decays); ZZ and WW are decay-filtered at generation
   (ZZ → qq + ℓℓ/ττ/νν, WW → qq + ℓν), so e.g. ZZ → ℓℓττ is missing from the ℓℓ
   background. Z/γ*→qq and WW have extra samples generated with a truth-level missing-momentum
   filter (`samples.MISSING_FILTER`, efficiency ≈ 2.4% for Z→qq, 39% for WW → qqℓν;
   4x the events for WW); they replace the events of the inclusive samples that pass the filter (`summary.json` checks how many selected events
   of each process fail the filter).
6. MC statistics: 100k events per sample, against tens to hundreds of millions for the
   note's backgrounds. Same binning as the note (ℓℓ: m_recoil 120–140 GeV in 0.25 GeV
   bins; νν: m_rec × m_jj in 5 × 1 GeV bins); to be coarsened if the MC error or the
   share of information without background MC is large.
7. Fit: Fisher matrix in numpy instead of Combine (identical for the Asimov dataset);
   backgrounds float freely (analysis II used 5% log-normal constraints); MC statistics
   reported as a separate error, not as nuisance parameters, so compare with 1.74%.
8. Scope: 240 GeV only; no Z(qq)H channel; ZH and WW fusion not separated.
9. Detector: stock IDEA card (inner layer 13.7 mm, 0.33% X0) instead of the note's
   winter2023 card (12 mm, 0.30% X0).

### Where we stand (baseline, 2026-12-04)

| | σ(μ_cc), ours | FCC note |
|---|---|---|
| Z(νν)H | 2.30 % | 1.74 % (analysis II, Table 14) |
| Z(ℓℓ)H | 4.03 % | 3.47 % (Table 5) |
| Combined | 1.98 % (seed 1); 1.975 ± 0.029 % over 6 seeds | not quoted for this combination |

These are for the stock IDEA design at 500k events per sample. The MC statistical error is
0.014 %, and 18 % of the μ_cc information comes from bins without background MC. The gap to the
note comes mostly from the tagger and, in Z(ℓℓ)H, from the note's neural-network classifier: its
WW* and ZZ* separation is much stronger than our cut-based categories. One design at this size
costs about 100 CPU-hours (5.3 h on 64 workers; `cost` in `result.json`).
