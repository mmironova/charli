# Delphes cards

| File | What it is |
|---|---|
| `delphes_card_IDEA.stock.tcl` | Unchanged copy of `delphes/cards/delphes_card_IDEA.tcl` from Key4hep 2026-04-08 (md5 `f6d0ca7e419560013d9d37a39c0cc3b5`). Reference only. |
| `edm4hep_output_config.tcl` | EDM4hep output settings, copied from k4SimDelphes 00-07-06. |
| `generator_only.tcl` | Delphes card that only writes generator particles; used once per Pythia8 sample. |
| `count_events.tcl` | Delphes card that writes nothing; used to count events in stdhep files. |
| `pythia/*.cmd` | FCC-config winter2023 Pythia8 cards for ZZ, WW and Z/γ*→qq. |
| `idea_template.tcl` | The stock card with the innermost vertex layer replaced by placeholders. Rendered per design by `detopt.design.render_card`. |
| `delphes_card_MuonColliderDet.stock.tcl` | Unchanged copy of `delphes/cards/delphes_card_MuonColliderDet.tcl` from Key4hep 2026-04-08 (md5 `8aa54d5694c5289a0238cf9192558f93`, = Delphes commit `7e6c201093`). Reference only. |
| `MuonCollider/*.tcl` | The files that card `source`s (jets, flavour, b- and tau-tagging), from Delphes commit `7e6c201093`. Key4hep's Delphes does not install them. |
| `maia_v0_material.json` | Phi-averaged material of every k4geo MAIA_v0 tracker element (`fullsim/maia_material.py`). |
| `maia_template.tcl` | MAIA (10 TeV muon collider) template, built by `scripts/make_maia_card.py`; do not edit by hand. |

The template differs from the stock card in one line: the first `VTXLOW` layer
of the `TrackCovariance` `DetectorGeometry` table.

```
stock:    1 VTXLOW -0.0965 0.0965 0.0137 0.000309 0.0937 2 0 1.5708 3e-06 3e-06 1
template: 1 VTXLOW -0.0965 0.0965 @@inner_radius_mm@@ @@material_x0_percent@@ 0.0937 2 0 1.5708 @@hit_resolution_um@@ @@hit_resolution_um@@ 1
```

| Placeholder | Meaning (design units) | Card column (SI) |
|---|---|---|
| `@@inner_radius_mm@@` | radius of the innermost vertex layer, mm | `r`, m |
| `@@material_x0_percent@@` | material of the innermost vertex layer, % X0 | `w`, m of silicon (X0 = 0.0937 m kept fixed) |
| `@@hit_resolution_um@@` | single-hit resolution, µm (both sides) | `reso_up`, `reso_down`, m |

Unit conversions are done in `detopt/design.py` (`card_values`), not in the
card. Only the innermost layer changes; the other two `VTXLOW` layers, their
z extent (±96.5 mm for layer 1) and every other subsystem stay as in the stock
card.

`detopt.design.BASELINE` (13.7 mm, 0.32978 % X0 = 0.309 mm Si, 3 µm) renders
back to `delphes_card_IDEA.stock.tcl` byte for byte; `tests/test_design.py`
checks this.

Placeholders use `@@...@@` because Tcl already uses `$` and `{}`.

Delphes' Tcl reader aborts on `source`, so a card that adds settings (for
example `set MaxEvents`) has to be the full card text plus the extra lines.

## MAIA (muon collider) template

`maia_template.tcl` is `delphes_card_MuonColliderDet.stock.tcl` with:

1. the field at 5 T (one Tcl variable `B`), and the propagators' field region at MAIA's
   (coil mid-radius 1.678 m, |z| 2.307 m);
2. the parametrised pT smearing (`ChargedHadron/Electron/MuonMomentumSmearing`) replaced by
   `TrackCovariance` with the MAIA tracker (`TrackMergerPre` before it, `MuonTrackFilter`
   after it for the muon-ID modules); the forward muons (|eta| > 2.5) keep their 10 % smearing;
3. the innermost vertex barrel double layer templated with the same three placeholders as IDEA;
4. its `source` includes inlined, so the card is self-contained.

The geometry table (58 elements, 98 lines with both sides and the GRIDFIX pseudo-layer) comes from k4geo MAIA_v0 as shipped in
mucoll-sim v3.2 (k4geo 00-27): positions and extents from the compact XML and DDRec
`ZPlanarData`/`ZDiskPetalsData`, material from straight rays traced through the full
DD4hep geometry and averaged over phi (`fullsim/maia_material.py`, run with
`./run-mucoll.sh`), written as silicon-equivalent thicknesses (X0 = 0.0937 m). Resolutions:
vertex 5 x 5 um, inner/outer tracker 7 um (r-phi) x 90 um (z, or R on disks) (MAIA paper
Table 2, MAIAConfig digitisers). Not modelled: the beam-pipe cones and conical support shell
that follow the nozzle at the 10 degree acceptance edge, the nozzles.

```
template: 1 VXDB0 -0.065 0.065 @@inner_radius_mm@@ @@material_x0_percent@@ 0.0937 2 0 1.5708 @@hit_resolution_um@@ @@hit_resolution_um@@ 1
          1 VXDB0 -0.065 0.065 [expr {@@inner_radius_mm@@ + 0.00205}] @@material_x0_percent@@ 0.0937 2 0 1.5708 @@hit_resolution_um@@ @@hit_resolution_um@@ 1
```

The two lines are the two planes of the double layer (k4geo: 2.05 mm apart); both get the
design's material and resolution. The geometry block is a double-quoted Tcl string so that
Tcl evaluates the `[expr]`; no square brackets or `$` may appear in its comments.
Baseline and bounds, with sources: `detopt/colliders/muon_collider.py`.

`GRIDFIX` (|z| = 6.6 cm, r < 1.17 cm, 1 m resolution, no material) is not detector
material: `TrackCovariance::Init` aborts when a track on its fixed pT-theta grid has no
measurement at all, which happens in MAIA for pT = 0.1, 0.2 GeV at theta = 10 degrees.

Validation against the MAIA paper (no BIB): `scripts/maia_validation.py`,
`scripts/plot_maia_validation.py`.
