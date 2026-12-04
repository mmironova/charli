#######################################
# detopt: MAIA (10 TeV muon collider) template, built by scripts/make_maia_card.py
# from delphes_card_MuonColliderDet.tcl (Key4hep 2026-04-08). Changes: 5 T field,
# TrackCovariance with the MAIA tracker instead of parametrised pT smearing, and the
# innermost vertex barrel layer templated (three placeholders, filled by detopt.design).
# See cards/README.md. Do not edit by hand: change the script and rerun it.
#######################################

# MAIA solenoid (k4geo MAIA_v0 Field_Solenoid_Analytic_5T): 5 T inside the coil.
set B 5

#######################################
# Muon Collider Detector TARGET model
#
# Michele Selvaggi michele.selvaggi@cern.ch
# Ulrike Schnoor ulrike.schnoor@cern.ch
#
#
# !!! DISCLAIMER !!!
#
# The parameterisation of the Muon Collider
# has to be intended as a target performance.
# This has not been validated by full simulation.
# Hybrid between FCC-hh and CLIC performance.
#
#
#######################################

#######################################
# Order of execution of various modules
#######################################

set ExecutionPath {
    ParticlePropagator
    TrackMergerProp

    DenseProp
    DenseMergeTracks
    DenseTrackFilter

    ChargedHadronTrackingEfficiency
    ElectronTrackingEfficiency
    MuonTrackingEfficiency
    ForwardMuonEfficiency

    TrackMergerPre
    TrackSmearing
    ForwardMuonMomentumSmearing

    TrackMerger
    MuonTrackFilter

    ECal
    HCal

    Calorimeter
    EFlowMerger
    EFlowFilter

    PhotonEfficiency
    PhotonIsolation

    ElectronFilter
    ElectronEfficiency
    ElectronIsolation

    ChargedHadronFilter

    MuonEfficiency
    MuonIsolation

    UniqueObjectFinder

    NeutrinoFilter
    GenJetFinder


    FastJetFinderKt
    FastJetFinderVLC_R02_N2
    FastJetFinderVLC_R02_N3
    FastJetFinderVLC_R02_N4
    FastJetFinderVLC_R02_N5
    FastJetFinderVLC_R02_N6
    FastJetFinderVLC_R05_N2
    FastJetFinderVLC_R05_N3
    FastJetFinderVLC_R05_N4
    FastJetFinderVLC_R05_N5
    FastJetFinderVLC_R05_N6
    FastJetFinderVLC_R07_N2
    FastJetFinderVLC_R07_N3
    FastJetFinderVLC_R07_N4
    FastJetFinderVLC_R07_N5
    FastJetFinderVLC_R07_N6
    FastJetFinderVLC_R10_N2
    FastJetFinderVLC_R10_N3
    FastJetFinderVLC_R10_N4
    FastJetFinderVLC_R10_N5
    FastJetFinderVLC_R10_N6
    FastJetFinderVLC_R12_N2
    FastJetFinderVLC_R12_N3
    FastJetFinderVLC_R12_N4
    FastJetFinderVLC_R12_N5
    FastJetFinderVLC_R12_N6
    FastJetFinderVLC_R15_N2
    FastJetFinderVLC_R15_N3
    FastJetFinderVLC_R15_N4
    FastJetFinderVLC_R15_N5
    FastJetFinderVLC_R15_N6

    FastJetFinderVLC_R05_inclusive
    FastJetFinderVLC_R02_inclusive
    FastJetFinderVLC_R07_inclusive
    FastJetFinderVLC_R10_inclusive
    FastJetFinderVLC_R12_inclusive
    FastJetFinderVLC_R15_inclusive

    MissingET
    GenMissingET

    JetMomentumSmearing_VLCR02N2
    JetMomentumSmearing_VLCR02N3
    JetMomentumSmearing_VLCR02N4
    JetMomentumSmearing_VLCR02N5
    JetMomentumSmearing_VLCR02N6
    JetMomentumSmearing_VLCR02_inclusive
    JetMomentumSmearing_VLCR05N2
    JetMomentumSmearing_VLCR05N3
    JetMomentumSmearing_VLCR05N4
    JetMomentumSmearing_VLCR05N5
    JetMomentumSmearing_VLCR05N6
    JetMomentumSmearing_VLCR05_inclusive
    JetMomentumSmearing_VLCR07N2
    JetMomentumSmearing_VLCR07N3
    JetMomentumSmearing_VLCR07N4
    JetMomentumSmearing_VLCR07N5
    JetMomentumSmearing_VLCR07N6
    JetMomentumSmearing_VLCR07_inclusive
    JetMomentumSmearing_VLCR10N2
    JetMomentumSmearing_VLCR10N3
    JetMomentumSmearing_VLCR10N4
    JetMomentumSmearing_VLCR10N5
    JetMomentumSmearing_VLCR10N6
    JetMomentumSmearing_VLCR10_inclusive
    JetMomentumSmearing_VLCR12N2
    JetMomentumSmearing_VLCR12N3
    JetMomentumSmearing_VLCR12N4
    JetMomentumSmearing_VLCR12N5
    JetMomentumSmearing_VLCR12N6
    JetMomentumSmearing_VLCR12_inclusive
    JetMomentumSmearing_VLCR15N2
    JetMomentumSmearing_VLCR15N3
    JetMomentumSmearing_VLCR15N4
    JetMomentumSmearing_VLCR15N5
    JetMomentumSmearing_VLCR15N6
    JetMomentumSmearing_VLCR15_inclusive


    JetFlavorAssociation_R02N2
    JetFlavorAssociation_R02N3
    JetFlavorAssociation_R02N4
    JetFlavorAssociation_R02N5
    JetFlavorAssociation_R02N6
    JetFlavorAssociation_R05N2
    JetFlavorAssociation_R05N3
    JetFlavorAssociation_R05N4
    JetFlavorAssociation_R05N5
    JetFlavorAssociation_R05N6

    JetFlavorAssociation_R07N2
    JetFlavorAssociation_R07N3
    JetFlavorAssociation_R07N4
    JetFlavorAssociation_R07N5
    JetFlavorAssociation_R07N6

    JetFlavorAssociation_R10N2
    JetFlavorAssociation_R10N3
    JetFlavorAssociation_R10N4
    JetFlavorAssociation_R10N5
    JetFlavorAssociation_R10N6

    JetFlavorAssociation_R12N2
    JetFlavorAssociation_R12N3
    JetFlavorAssociation_R12N4
    JetFlavorAssociation_R12N5
    JetFlavorAssociation_R12N6

    JetFlavorAssociation_R15N2
    JetFlavorAssociation_R15N3
    JetFlavorAssociation_R15N4
    JetFlavorAssociation_R15N5
    JetFlavorAssociation_R15N6

    JetFlavorAssociation_R02_inclusive
    JetFlavorAssociation_R05_inclusive
    JetFlavorAssociation_R07_inclusive
    JetFlavorAssociation_R10_inclusive
    JetFlavorAssociation_R12_inclusive
    JetFlavorAssociation_R15_inclusive


    BTagging_WP50_R02N2
    BTagging_WP70_R02N2
    BTagging_WP90_R02N2
    BTagging_WP50_R02N3
    BTagging_WP70_R02N3
    BTagging_WP90_R02N3
    BTagging_WP50_R02N4
    BTagging_WP70_R02N4
    BTagging_WP90_R02N4
    BTagging_WP50_R02N5
    BTagging_WP70_R02N5
    BTagging_WP90_R02N5
    BTagging_WP50_R02N6
    BTagging_WP70_R02N6
    BTagging_WP90_R02N6
    BTagging_WP50_R05N2
    BTagging_WP70_R05N2
    BTagging_WP90_R05N2
    BTagging_WP50_R05N3
    BTagging_WP70_R05N3
    BTagging_WP90_R05N3
    BTagging_WP50_R05N4
    BTagging_WP70_R05N4
    BTagging_WP90_R05N4
    BTagging_WP50_R05N5
    BTagging_WP70_R05N5
    BTagging_WP90_R05N5
    BTagging_WP50_R05N6
    BTagging_WP70_R05N6
    BTagging_WP90_R05N6
    BTagging_WP50_R07N2
    BTagging_WP70_R07N2
    BTagging_WP90_R07N2
    BTagging_WP50_R07N3
    BTagging_WP70_R07N3
    BTagging_WP90_R07N3
    BTagging_WP50_R07N4
    BTagging_WP70_R07N4
    BTagging_WP90_R07N4
    BTagging_WP50_R07N5
    BTagging_WP70_R07N5
    BTagging_WP90_R07N5
    BTagging_WP50_R07N6
    BTagging_WP70_R07N6
    BTagging_WP90_R07N6
    BTagging_WP50_R10N2
    BTagging_WP70_R10N2
    BTagging_WP90_R10N2
    BTagging_WP50_R10N3
    BTagging_WP70_R10N3
    BTagging_WP90_R10N3
    BTagging_WP50_R10N4
    BTagging_WP70_R10N4
    BTagging_WP90_R10N4
    BTagging_WP50_R10N5
    BTagging_WP70_R10N5
    BTagging_WP90_R10N5
    BTagging_WP50_R10N6
    BTagging_WP70_R10N6
    BTagging_WP90_R10N6
    BTagging_WP50_R12N2
    BTagging_WP70_R12N2
    BTagging_WP90_R12N2
    BTagging_WP50_R12N3
    BTagging_WP70_R12N3
    BTagging_WP90_R12N3
    BTagging_WP50_R12N4
    BTagging_WP70_R12N4
    BTagging_WP90_R12N4
    BTagging_WP50_R12N5
    BTagging_WP70_R12N5
    BTagging_WP90_R12N5
    BTagging_WP50_R12N6
    BTagging_WP70_R12N6
    BTagging_WP90_R12N6
    BTagging_WP50_R15N2
    BTagging_WP70_R15N2
    BTagging_WP90_R15N2
    BTagging_WP50_R15N3
    BTagging_WP70_R15N3
    BTagging_WP90_R15N3
    BTagging_WP50_R15N4
    BTagging_WP70_R15N4
    BTagging_WP90_R15N4
    BTagging_WP50_R15N5
    BTagging_WP70_R15N5
    BTagging_WP90_R15N5
    BTagging_WP50_R15N6
    BTagging_WP70_R15N6
    BTagging_WP90_R15N6
    BTagging_WP50_R02_inclusive
    BTagging_WP70_R02_inclusive
    BTagging_WP90_R02_inclusive
    BTagging_WP50_R05_inclusive
    BTagging_WP70_R05_inclusive
    BTagging_WP90_R05_inclusive
    BTagging_WP50_R07_inclusive
    BTagging_WP70_R07_inclusive
    BTagging_WP90_R07_inclusive
    BTagging_WP50_R10_inclusive
    BTagging_WP70_R10_inclusive
    BTagging_WP90_R10_inclusive
    BTagging_WP50_R12_inclusive
    BTagging_WP70_R12_inclusive
    BTagging_WP90_R12_inclusive
    BTagging_WP50_R15_inclusive
    BTagging_WP70_R15_inclusive
    BTagging_WP90_R15_inclusive


    TauTagging_R02N2
    TauTagging_R02N3
    TauTagging_R02N4
    TauTagging_R02N5
    TauTagging_R02N6
    TauTagging_R05N2
    TauTagging_R05N3
    TauTagging_R05N4
    TauTagging_R05N5
    TauTagging_R05N6
    TauTagging_R07N2
    TauTagging_R07N3
    TauTagging_R07N4
    TauTagging_R07N5
    TauTagging_R07N6
    TauTagging_R10N2
    TauTagging_R10N3
    TauTagging_R10N4
    TauTagging_R10N5
    TauTagging_R10N6
    TauTagging_R12N2
    TauTagging_R12N3
    TauTagging_R12N4
    TauTagging_R12N5
    TauTagging_R12N6
    TauTagging_R15N2
    TauTagging_R15N3
    TauTagging_R15N4
    TauTagging_R15N5
    TauTagging_R15N6
    TauTagging_R02_inclusive
    TauTagging_R05_inclusive
    TauTagging_R07_inclusive
    TauTagging_R10_inclusive
    TauTagging_R12_inclusive
    TauTagging_R15_inclusive

    ScalarHT

    TreeWriter
}

#################################
# Propagate particles in cylinder
#################################

module ParticlePropagator ParticlePropagator {
    set InputArray Delphes/stableParticles

    set OutputArray stableParticles
    set ChargedHadronOutputArray chargedHadrons
    set ElectronOutputArray electrons
    set MuonOutputArray muons

    # radius of the magnetic field coverage in the calorimeter, in m
    set Radius 1.678
    # half-length of the magnetic field coverage in the calorimeter, in m
    set HalfLength 2.307

    # magnetic field, in T
    set Bz $B
}


##############
# Track merger
##############

module Merger TrackMergerProp {
# add InputArray InputArray
  add InputArray ParticlePropagator/chargedHadrons
  add InputArray ParticlePropagator/electrons
  add InputArray ParticlePropagator/muons
  set OutputArray tracks
}



####################################
# Track propagation to pseudo-pixel
####################################

module ParticlePropagator DenseProp {

  set InputArray TrackMergerProp/tracks

  # radius of the magnetic field coverage, in m
  set Radius 0.45
  set RadiusMax 1.678
  # half-length of the magnetic field coverage, in m
  set HalfLength 0.8
  set HalfLengthMax 2.307

  # magnetic field
  set Bz $B
}

#####################
# Dense Track merger
#####################

module Merger DenseMergeTracks {
# add InputArray InputArray
  add InputArray DenseProp/chargedHadrons
  add InputArray DenseProp/electrons
  add InputArray DenseProp/muons
  set OutputArray tracks
}


######################
#   Dense Track Filter
######################

module DenseTrackFilter DenseTrackFilter {

  set TrackInputArray DenseMergeTracks/tracks

  set TrackOutputArray tracks
  set ChargedHadronOutputArray chargedHadrons
  set ElectronOutputArray electrons
  set MuonOutputArray muons

  set EtaPhiRes 0.003
  set EtaMax 2.5

  set pi [expr {acos(-1)}]

  set nbins_phi [expr {$pi/$EtaPhiRes} ]
  set nbins_phi [expr {int($nbins_phi)} ]

  set PhiBins {}
  for {set i -$nbins_phi} {$i <= $nbins_phi} {incr i} {
    add PhiBins [expr {$i * $pi/$nbins_phi}]
  }

  set nbins_eta [expr {$EtaMax/$EtaPhiRes} ]
  set nbins_eta [expr {int($nbins_eta)} ]

  for {set i -$nbins_eta} {$i <= $nbins_eta} {incr i} {
    set eta [expr {$i * $EtaPhiRes}]
    add EtaPhiBins $eta $PhiBins
  }
}




####################################
# Charged hadron tracking efficiency
####################################

module Efficiency ChargedHadronTrackingEfficiency {
    set InputArray DenseTrackFilter/chargedHadrons
    set OutputArray chargedHadrons
    # tracking efficiency formula for charged hadrons

    set EfficiencyFormula { (pt <= 0.5) * (0.00) +
    (abs(eta) <= 2.0) * (pt > 0.5 && pt <= 1) * (0.90) +
    (abs(eta) <= 2.0) * (pt > 1) * (0.95) +
    (abs(eta) > 2.0 && abs(eta) < 2.43) * (pt > 0.5 && pt <= 1) * (0.80) +
    (abs(eta) > 2.0 && abs(eta) < 2.43) * (pt > 1.0) * (0.85) +
    (abs(eta) > 2.43 ) * (0.00)
   }
}

##############################
# Electron tracking efficiency
##############################

module Efficiency ElectronTrackingEfficiency {
    set InputArray DenseTrackFilter/electrons
    set OutputArray electrons

    set EfficiencyFormula { (pt <= 0.5) * (0.00) +
    (abs(eta) <= 2.0) * (pt > 0.5 && pt <= 1) * (0.90) +
    (abs(eta) <= 2.0) * (pt > 1) * (0.95) +
    (abs(eta) > 2.0 && abs(eta) < 2.43) * (pt > 0.5 && pt <= 1) * (0.80) +
    (abs(eta) > 2.0 && abs(eta) < 2.43) * (pt > 1.0) * (0.85) +
    (abs(eta) > 2.43 ) * (0.00)
   }
}

##########################
# Muon tracking efficiency
##########################

module Efficiency MuonTrackingEfficiency {
    set InputArray DenseTrackFilter/muons
    set OutputArray muons

    set EfficiencyFormula { (pt <= 0.5) * (0.00) +
    (abs(eta) <= 2.0) * (pt > 0.5 && pt <= 1) * (0.95) +
    (abs(eta) <= 2.0) * (pt > 1) * (0.99) +
    (abs(eta) > 2.0 && abs(eta) < 2.43) * (pt > 0.5 && pt <= 1) * (0.90) +
    (abs(eta) > 2.0 && abs(eta) < 2.43) * (pt > 1.0) * (0.95) +
    (abs(eta) > 2.43 ) * (0.00)
   }
}

##########################
# Forward Muon efficiency
##########################

## hypothetical forward muon spectrometer
module Efficiency ForwardMuonEfficiency {
    set InputArray ParticlePropagator/muons
    set OutputArray muons

    set EfficiencyFormula { (pt <= 0.5) * (0.00) +
    (abs(eta) < 2.5 )                   * (0.00) +
    (abs(eta) > 2.5 && abs(eta) < 8.0) * (pt > 0.5 && pt <= 1) * (0.90) +
    (abs(eta) > 2.5 && abs(eta) < 8.0) * (pt > 1.0) * (0.95) +
    (abs(eta) > 8.0 ) * (0.00)
   }
}


########################################
# Track covariance (replaces the stock card's parametrised pT smearing)
########################################

module Merger TrackMergerPre {
# add InputArray InputArray
  add InputArray ChargedHadronTrackingEfficiency/chargedHadrons
  add InputArray ElectronTrackingEfficiency/electrons
  add InputArray MuonTrackingEfficiency/muons
  set OutputArray tracks
}

module TrackCovariance TrackSmearing {

    set InputArray TrackMergerPre/tracks
    set OutputArray tracks

    ## minimum number of hits to accept a track
    set NMinHits 6

    ## magnetic field
    set Bz $B

    ## scale factors (as in the IDEA card; not validated for MAIA)
    set ElectronScaleFactor  {1.25}

    ## Double-quoted (not braced) so that Tcl evaluates the [expr] of the double layer.
    set DetectorGeometry "

      # MAIA tracker, built by scripts/make_maia_card.py from k4geo MAIA_v0 (k4geo 00-27,
      # mucoll-sim v3.2) and its phi-averaged material (cards/maia_v0_material.json,
      # fullsim/maia_material.py). Every element is written as a silicon-equivalent
      # thickness: w = (x/X0 at normal incidence) * 0.0937 m, X0 = 0.0937 m.
      # Resolutions: vertex 5 um x 5 um, inner/outer tracker 7 um (r-phi) x 90 um (z, or R
      # on disks) (MAIA paper Table 2, MAIAConfig TrackerDigi).
      # This block is a double-quoted Tcl string: no square brackets or dollar signs in
      # these comments, Tcl would evaluate them.
      # Not included: the beam pipe cones and the conical beam pipe shell (they follow the
      # nozzle, at the 10 degree acceptance edge), the nozzles, cables beyond those listed.
      #
      # Layer type 1 = R (barrel) or 2 = z (forward/backward)
      # Layer label
      # Minimum dimension z for barrel or R for forward
      # Maximum dimension z for barrel or R for forward
      # R/z location of layer
      # Thickness (meters)
      # Radiation length (meters)
      # Number of measurements in layers (1D or 2D)
      # Stereo angle (rad) - 0(pi/2) = axial(z) layer - Upper side
      # Stereo angle (rad) - 0(pi/2) = axial(z) layer - Lower side
      # Resolution Upper side (meters) - 0 = no measurement
      # Resolution Lower side (meters) - 0 = no measurement
      # measurement flag = T, scattering only = F
      #
      # The two VXDB0 lines are the innermost vertex barrel double layer (detopt design
      # point): inner plane at the design radius, outer plane 2.05 mm further out.
      # GRIDFIX is not detector material: a 1 m resolution pseudo-measurement that keeps
      # TrackCovariance's initialisation grid from aborting (see make_maia_card.py).

      # barrel  name  zmin  zmax  r  w (m)  X0  n_meas  th_up  th_down  reso_up  reso_down  flag

      1 PIPE -0.1336 0.1336 0.0235 0.000264175 0.0937 0 0 0 0 0 0
      1 VXDB0 -0.065 0.065 @@inner_radius_mm@@ @@material_x0_percent@@ 0.0937 2 0 1.5708 @@hit_resolution_um@@ @@hit_resolution_um@@ 1
      1 VXDB0 -0.065 0.065 [expr {@@inner_radius_mm@@ + 0.00205}] @@material_x0_percent@@ 0.0937 2 0 1.5708 @@hit_resolution_um@@ @@hit_resolution_um@@ 1
      1 VXDB1 -0.065 0.065 0.051165 0.000202351 0.0937 2 0 1.5708 5e-06 5e-06 1
      1 VXDB2 -0.065 0.065 0.074165 0.000203926 0.0937 2 0 1.5708 5e-06 5e-06 1
      1 VXDB3 -0.065 0.065 0.102165 0.000205617 0.0937 2 0 1.5708 5e-06 5e-06 1
      1 VXDSHELL -0.065 0.065 0.116 0.000100322 0.0937 0 0 0 0 0 0
      1 VXDSHELLCU -0.5 -0.065 0.116 0.000537628 0.0937 0 0 0 0 0 0
      1 VXDSHELLCU 0.065 0.5 0.116 0.000537628 0.0937 0 0 0 0 0 0
      1 ITB0 -0.4816 0.4816 0.127185 0.00085955 0.0937 2 0 1.5708 7e-06 9e-05 1
      1 ITB0SUP -0.4816 0.4816 0.1322 0.000159488 0.0937 0 0 0 0 0 0
      1 ITB1 -0.4816 0.4816 0.340185 0.000884165 0.0937 2 0 1.5708 7e-06 9e-05 1
      1 ITB1SUP -0.4816 0.4816 0.3452 0.000158094 0.0937 0 0 0 0 0 0
      1 ITB2 -0.6923 0.6923 0.554185 0.00088653 0.0937 2 0 1.5708 7e-06 9e-05 1
      1 ITB2SUP -0.6923 0.6923 0.5592 0.000158094 0.0937 0 0 0 0 0 0
      1 ITINTLK -0.7123 -0.5016 0.5349 0.00055798 0.0937 0 0 0 0 0 0
      1 ITINTLK 0.5016 0.7123 0.5349 0.00055798 0.0937 0 0 0 0 0 0
      1 ITTUBE -2.306 2.306 0.5717 0.00116246 0.0937 0 0 0 0 0 0
      1 OTB0 -1.2642 1.2642 0.824 0.00101929 0.0937 2 0 1.5708 7e-06 9e-05 1
      1 OTB0SUP -1.2642 1.2642 0.8294 0.000241791 0.0937 0 0 0 0 0 0
      1 OTB1 -1.2642 1.2642 1.153 0.000975328 0.0937 2 0 1.5708 7e-06 9e-05 1
      1 OTB1SUP -1.2642 1.2642 1.1632 0.000147952 0.0937 0 0 0 0 0 0
      1 OTB2SUP -1.2642 1.2642 1.4762 0.000180338 0.0937 0 0 0 0 0 0
      1 OTB2 -1.2642 1.2642 1.4915 0.000941126 0.0937 2 0 1.5708 7e-06 9e-05 1

      # forward  name  Rmin  Rmax  z  w (m)  X0  n_meas  th_up  th_down  reso_up  reso_down  flag

      2 VXDCABLE 0.03 0.115 -0.066 0.000130539 0.0937 0 0 0 0 0 0
      2 VXDCABLE 0.03 0.115 0.066 0.000130539 0.0937 0 0 0 0 0 0
      2 VXDD0A 0.025 0.112 -0.08 0.000329995 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDD0A 0.025 0.112 0.08 0.000329995 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDD0B 0.025 0.112 -0.08433 0.000329574 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDD0B 0.025 0.112 0.08433 0.000329574 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDD1A 0.031 0.112 -0.12 0.000328271 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDD1A 0.031 0.112 0.12 0.000328271 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDD1B 0.031 0.112 -0.12433 0.000329501 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDD1B 0.031 0.112 0.12433 0.000329501 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDD2A 0.038 0.112 -0.2 0.000329995 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDD2A 0.038 0.112 0.2 0.000329995 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDD2B 0.038 0.112 -0.20433 0.000329995 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDD2B 0.038 0.112 0.20433 0.000329995 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDD3A 0.053 0.112 -0.28 0.000329995 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDD3A 0.053 0.112 0.28 0.000329995 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDD3B 0.053 0.112 -0.28433 0.000329995 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDD3B 0.053 0.112 0.28433 0.000329995 0.0937 2 0 1.5708 5e-06 5e-06 1
      2 VXDENDCU 0.0892 0.115 -0.495 0.000437306 0.0937 0 0 0 0 0 0
      2 VXDENDCU 0.0892 0.115 0.495 0.000437306 0.0937 0 0 0 0 0 0
      2 VXDENDCF 0.0892 0.116 -0.4996 6.68814e-05 0.0937 0 0 0 0 0 0
      2 VXDENDCF 0.0892 0.116 0.4996 6.68814e-05 0.0937 0 0 0 0 0 0
      2 ITINTLKD0 0.127 0.534 -0.5025 0.00055798 0.0937 0 0 0 0 0 0
      2 ITINTLKD0 0.127 0.534 0.5025 0.00055798 0.0937 0 0 0 0 0 0
      2 ITINTLKD1 0.536 0.57 -0.7131 0.00055798 0.0937 0 0 0 0 0 0
      2 ITINTLKD1 0.536 0.57 0.7131 0.00055798 0.0937 0 0 0 0 0 0
      2 ITD0 0.095 0.4272 -0.521 0.00115749 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 ITD0 0.095 0.4272 0.521 0.00115749 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 ITD0SUP 0.095 0.405 -0.5144 0.000306889 0.0937 0 0 0 0 0 0
      2 ITD0SUP 0.095 0.405 0.5144 0.000306889 0.0937 0 0 0 0 0 0
      2 ITD1 0.147 0.5547 -0.805 0.00115542 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 ITD1 0.147 0.5547 0.805 0.00115542 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 ITD1SUP 0.147 0.555 -0.8185 0.00028643 0.0937 0 0 0 0 0 0
      2 ITD1SUP 0.147 0.555 0.8185 0.00028643 0.0937 0 0 0 0 0 0
      2 ITD2 0.19 0.5524 -1.09 0.00115873 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 ITD2 0.19 0.5524 1.09 0.00115873 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 ITD2SUP 0.19 0.555 -1.0835 0.00028643 0.0937 0 0 0 0 0 0
      2 ITD2SUP 0.19 0.555 1.0835 0.00028643 0.0937 0 0 0 0 0 0
      2 ITD3 0.212 0.5593 -1.374 0.00110981 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 ITD3 0.212 0.5593 1.374 0.00110981 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 ITD3SUP 0.213 0.555 -1.3875 0.000318979 0.0937 0 0 0 0 0 0
      2 ITD3SUP 0.213 0.555 1.3875 0.000318979 0.0937 0 0 0 0 0 0
      2 ITD4 0.237 0.5541 -1.658 0.00110453 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 ITD4 0.237 0.5541 1.658 0.00110453 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 ITD4SUP 0.237 0.555 -1.6515 0.000318979 0.0937 0 0 0 0 0 0
      2 ITD4SUP 0.237 0.555 1.6515 0.000318979 0.0937 0 0 0 0 0 0
      2 ITD5 0.264 0.5509 -1.943 0.00110999 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 ITD5 0.264 0.5509 1.943 0.00110999 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 ITD5SUP 0.265 0.555 -1.9565 0.000343158 0.0937 0 0 0 0 0 0
      2 ITD5SUP 0.265 0.555 1.9565 0.000343158 0.0937 0 0 0 0 0 0
      2 ITD6 0.284 0.5558 -2.187 0.00109793 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 ITD6 0.284 0.5558 2.187 0.00109793 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 ITD6SUP 0.284 0.555 -2.1805 0.000343158 0.0937 0 0 0 0 0 0
      2 ITD6SUP 0.284 0.555 2.1805 0.000343158 0.0937 0 0 0 0 0 0
      2 OTINTLKD 0.809 1.4997 -1.285 0.00055798 0.0937 0 0 0 0 0 0
      2 OTINTLKD 0.809 1.4997 1.285 0.00055798 0.0937 0 0 0 0 0 0
      2 OTD0 0.6175 1.4302 -1.31 0.00125505 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 OTD0 0.6175 1.4302 1.31 0.00125505 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 OTD0SUP 0.58 1.4302 -1.3205 0.000339438 0.0937 0 0 0 0 0 0
      2 OTD0SUP 0.58 1.4302 1.3205 0.000339438 0.0937 0 0 0 0 0 0
      2 OTD1 0.6175 1.4302 -1.617 0.00124986 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 OTD1 0.6175 1.4302 1.617 0.00124986 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 OTD1SUP 0.58 1.4302 -1.6075 0.000339438 0.0937 0 0 0 0 0 0
      2 OTD1SUP 0.58 1.4302 1.6075 0.000339438 0.0937 0 0 0 0 0 0
      2 OTD2 0.6175 1.4302 -1.883 0.00124664 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 OTD2 0.6175 1.4302 1.883 0.00124664 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 OTD2SUP 0.58 1.4302 -1.8935 0.000339438 0.0937 0 0 0 0 0 0
      2 OTD2SUP 0.58 1.4302 1.8935 0.000339438 0.0937 0 0 0 0 0 0
      2 OTD3 0.6175 1.4302 -2.19 0.00123796 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 OTD3 0.6175 1.4302 2.19 0.00123796 0.0937 2 0 1.5708 7e-06 9e-05 1
      2 OTD3SUP 0.58 1.4302 -2.1805 0.000339438 0.0937 0 0 0 0 0 0
      2 OTD3SUP 0.58 1.4302 2.1805 0.000339438 0.0937 0 0 0 0 0 0
      2 GRIDFIX 0 0.000177 -0.001 0 0.0937 1 0 0 1 0 1
      2 GRIDFIX 0 0.000177 0.001 0 0.0937 1 0 0 1 0 1
    "
}


###############################
# Momentum resolution for muons
###############################

module MomentumSmearing ForwardMuonMomentumSmearing {
    set InputArray ForwardMuonEfficiency/muons
    set OutputArray muons

    # Resolution given in dpT/pT assume constant 10% regardless of energy
    set ResolutionFormula {
              (abs(eta) >= 2.5 && abs(eta) < 8.0) * (0.10)                     
 }
}


##############
# Track merger
##############

module Merger TrackMerger {
    # add InputArray InputArray
    add InputArray TrackSmearing/tracks
    set OutputArray tracks
}


##########################################
# Smeared muon tracks (for muon ID below)
##########################################

module PdgCodeFilter MuonTrackFilter {
    set InputArray TrackMerger/tracks
    set OutputArray muons
    set Invert true
    add PdgCode {13}
    add PdgCode {-13}
}

#############
#   ECAL
#############

module SimpleCalorimeter ECal {
    set ParticleInputArray ParticlePropagator/stableParticles
    set TrackInputArray TrackMerger/tracks

    set TowerOutputArray ecalTowers
    set EFlowTrackOutputArray eflowTracks
    set EFlowTowerOutputArray eflowPhotons

    set IsEcal true

    set EnergyMin 0.5
    set EnergySignificanceMin 1.0

    set SmearTowerCenter true

    set pi [expr {acos(-1)}]

    # lists of the edges of each tower in eta and phi
    # each list starts with the lower edge of the first tower
    # the list ends with the higher edged of the last tower

    #ECAL barrel: dphi = 0.2 degree, deta=0.003 towers up to |eta| <=1.2
    #ECAL endcaps: dphi = 0.8 degree, deta=0.02 towers up to |eta| <=2.5

    #barrel:
    #dphi = 0.2 degree towers up to eta <=1.2
    set PhiBins {}
    for {set i -900} {$i <= 900} {incr i} {
	add PhiBins [expr {$i * $pi/900.0 }]
    }
    # 0.003 unit (5x5 mm^2) in eta up to eta <=1.2
    for {set i -400} {$i <=400} {incr i} {
	set eta [expr {$i * 0.003}]
	add EtaPhiBins $eta $PhiBins
    }

    #endcaps:
    #dphi = 0.8 degree towers for 1.2 < eta <=2.5
    set PhiBins {}
    for {set i -225} {$i <= 225} {incr i} {
	add PhiBins [expr {$i * $pi/225.}]
    }
    #deta=0.02 units for 1.2 < |eta| <=2.5
    #first, from -2.5 to -1.2, there will be (1.3/0.02=)65 segments
    for {set i 1} {$i <=66} {incr i} {
	set eta [expr {-2.52 + $i * 0.02}]
	add EtaPhiBins $eta $PhiBins
    }
    #same for 1.2 to 2.5
    for  {set i 1} {$i <=66} {incr i} {
	set eta [expr {1.18 + $i*0.02}]
	add EtaPhiBins $eta $PhiBins
    }


    # default energy fractions {abs(PDG code)} {fraction of energy deposited in ECAL}

    add EnergyFraction {0} {0.0}
    # energy fractions for e, gamma and pi0
    add EnergyFraction {11} {1.0}
    add EnergyFraction {22} {1.0}
    add EnergyFraction {111} {1.0}
    # energy fractions for muon, neutrinos and neutralinos
    add EnergyFraction {12} {0.0}
    add EnergyFraction {13} {0.0}
    add EnergyFraction {14} {0.0}
    add EnergyFraction {16} {0.0}
    add EnergyFraction {1000022} {0.0}
    add EnergyFraction {1000023} {0.0}
    add EnergyFraction {1000025} {0.0}
    add EnergyFraction {1000035} {0.0}
    add EnergyFraction {1000045} {0.0}
    # energy fractions for K0short and Lambda
    add EnergyFraction {310} {0.3}
    add EnergyFraction {3122} {0.3}

    # set ECalResolutionFormula {resolution formula as a function of eta and energy}
    set ResolutionFormula {
	(abs(eta) <= 0.78 )  * sqrt(energy^2*0.01^2 + energy*0.156^2)+
	(abs(eta) > 0.78 && abs(eta) <=0.83 ) * sqrt( energy^2*0.01^2 + energy*0.175^2  ) +
	(abs(eta) <= 2.5 && abs(eta) > 0.83) * sqrt( energy^2*0.01^2 + energy*0.151^2  )}
}

#############
#   HCAL
#############

module SimpleCalorimeter HCal {
    set ParticleInputArray ParticlePropagator/stableParticles
    set TrackInputArray ECal/eflowTracks

    set TowerOutputArray hcalTowers
    set EFlowTrackOutputArray eflowTracks
    set EFlowTowerOutputArray eflowNeutralHadrons

    set IsEcal false

    set EnergyMin 1.0
    set EnergySignificanceMin 1.0

    set SmearTowerCenter true

    set pi [expr {acos(-1)}]

    # lists of the edges of each tower in eta and phi
    # each list starts with the lower edge of the first tower
    # the list ends with the higher edged of the last tower


    #HCAL barrel: dphi = 1 degree, deta= 0.02 towers up to |eta| <=0.8
    #HCAL ring: dphi = 1 degree, deta= 0.02 towers up to |eta| <=0.9
    #HCAL endcaps: dphi = 6 degree, deta = 0.1  up to |eta| <=2.5
    #HCAL cell sizes always 30x30 mm^2

    #barrel and ring:
    #dphi = 1 degree up to |eta| <=0.9
    set PhiBins {}
    for {set i -180} {$i <=180} {incr i} {
	add PhiBins [expr {$i * $pi/180.0}]
    }
    #deta= 0.02 towers up to |eta| <=0.9
    for {set i -45} {$i <=45} {incr i} {
	set eta [expr {$i * 0.02}]
	add EtaPhiBins $eta $PhiBins
    }

    #endcaps:
    # dphi = 6 degree
    set PhiBins {}
    for {set i -30} {$i <=30} {incr i} {
	add PhiBins [expr {$i * $pi/30.0}]
    }
    # deta =0.1 for 0.9 < |eta| <=2.5
    #for -2.5 to -0.9, 21 segments
    for {set i 1} {$i <=17} {incr i} {
	set eta [expr {-2.5 + $i * 0.1}]
	add EtaPhiBins $eta $PhiBins
    }
    #same for 0.9 to 2.5
    for {set i 1} {$i <=17} {incr i} {
	set eta [expr {0.8 + $i * 0.1 }]
	add EtaPhiBins $eta $PhiBins
    }

    # default energy fractions {abs(PDG code)} {Fecal Fhcal}
    add EnergyFraction {0} {1.0}
    # energy fractions for e, gamma and pi0
    add EnergyFraction {11} {0.0}
    add EnergyFraction {22} {0.0}
    add EnergyFraction {111} {0.0}
    # energy fractions for muon, neutrinos and neutralinos
    add EnergyFraction {12} {0.0}
    add EnergyFraction {13} {0.0}
    add EnergyFraction {14} {0.0}
    add EnergyFraction {16} {0.0}
    add EnergyFraction {1000022} {0.0}
    add EnergyFraction {1000023} {0.0}
    add EnergyFraction {1000025} {0.0}
    add EnergyFraction {1000035} {0.0}
    add EnergyFraction {1000045} {0.0}
    # energy fractions for K0short and Lambda
    add EnergyFraction {310} {0.7}
    add EnergyFraction {3122} {0.7}

    # set HCalResolutionFormula {resolution formula as a function of eta and energy}
    #CLICdet internal studies
    set ResolutionFormula {
	(abs(eta)<= 0.3) * sqrt(1.38^2  + energy*0.308^2  + energy^2*0.050^2) +
	 (abs(eta)<= 0.78 && abs(eta) > 0.3) * sqrt(1.25^2  + energy*0.322^2  + energy^2*0.048^2) +
	 (abs(eta)<=1.099 && abs(eta) > 0.78) * sqrt(  1.159^2 + energy*0.341^2 + energy^2*0.049^2 ) +
	 (abs(eta)<=2.5 && abs(eta)> 1.099) * sqrt( 1.09^2 + energy*0.319^2 + energy^2*0.052^2  )
	}

}

#################
# Electron filter
#################

module PdgCodeFilter ElectronFilter {
    set InputArray HCal/eflowTracks
    set OutputArray electrons
    set Invert true
    add PdgCode {11}
    add PdgCode {-11}
}

######################
# ChargedHadronFilter
######################

module PdgCodeFilter ChargedHadronFilter {
    set InputArray HCal/eflowTracks
    set OutputArray chargedHadrons

    add PdgCode {11}
    add PdgCode {-11}
    add PdgCode {13}
    add PdgCode {-13}
}



###################################################
# Tower Merger (in case not using e-flow algorithm)
###################################################

module Merger Calorimeter {
    # add InputArray InputArray
    add InputArray ECal/ecalTowers
    add InputArray HCal/hcalTowers
    add InputArray MuonTrackFilter/muons
    set OutputArray towers
}


####################
# Energy flow merger
####################

module Merger EFlowMerger {
    # add InputArray InputArray
    add InputArray HCal/eflowTracks
    add InputArray ECal/eflowPhotons
    add InputArray HCal/eflowNeutralHadrons
    set OutputArray eflow
}

######################
# EFlowFilter
######################

module PdgCodeFilter EFlowFilter {
  set InputArray EFlowMerger/eflow
  set OutputArray eflow

  add PdgCode {11}
  add PdgCode {-11}
  add PdgCode {13}
  add PdgCode {-13}
}


###################
# Photon efficiency
###################

module Efficiency PhotonEfficiency {
    set InputArray ECal/eflowPhotons
    set OutputArray photons

    # set EfficiencyFormula {efficiency formula as a function of eta and pt}

    # efficiency formula for photons
    set EfficiencyFormula {
	(energy < 2.0 ) * (0.000) +
	(energy >= 2.0) * (abs(eta) < 0.7)*(0.94) +
	(energy >= 2.0) * (abs(eta) >=0.7 && abs(eta) <=2.5) * (0.9)	}

}


##################
# Photon isolation
##################

module Isolation PhotonIsolation {
    set CandidateInputArray PhotonEfficiency/photons
    set IsolationInputArray EFlowMerger/eflow

    set OutputArray photons

    set DeltaRMax 0.1

    set PTMin 0.5

    set PTRatioMax 0.2
}


#####################
# Electron efficiency
#####################

module Efficiency ElectronEfficiency {
    set InputArray ElectronFilter/electrons
    set OutputArray electrons

    # set EfficiencyFormula {efficiency formula as a function of eta and pt}

    set EfficiencyFormula {
	(energy < 3.0 ) * ( 0.00 ) +
  (abs(eta) > 2.50) * ( 0.00 ) +
	( energy >=3 && energy < 8  ) * (abs(eta) > 1.95 && abs(eta) < 2.50)  * (0.58 ) +
	( energy >=3 && energy < 8  ) * (abs(eta) <= 1.95 && abs(eta) > 1.22) * ( 0.7 ) +
	( energy >=3 && energy < 8  ) * (abs(eta) <= 1.22 && abs(eta) > 1.1 ) * ( 0.6 ) +
	( energy >=3 && energy < 8  ) * (abs(eta) <= 1.1 && abs(eta) > 0.91 ) * ( 0.7 ) +
	( energy >=3 && energy < 8  ) * (abs(eta) <= 0.91 && abs(eta) > 0.69) * ( 0.8 ) +
	( energy >=3 && energy < 8  ) * (abs(eta) <= 0.69)                    * (0.84 ) +
	( energy >=8 && energy < 13  ) * (abs(eta) > 1.95 && abs(eta) < 2.50)  * (  0.6 ) +
	( energy >=8 && energy < 13  ) * (abs(eta) <= 1.95 && abs(eta) > 1.22) * ( 0.76 ) +
	( energy >=8 && energy < 13  ) * (abs(eta) <= 1.22 && abs(eta) > 1.1 ) * ( 0.67 ) +
	( energy >=8 && energy < 13  ) * (abs(eta) <= 1.1 && abs(eta) > 0.91 ) * ( 0.78 ) +
	( energy >=8 && energy < 13  ) * (abs(eta) <= 0.91 && abs(eta) > 0.69) * ( 0.86 ) +
	( energy >=8 && energy < 13  ) * (abs(eta) <= 0.69)                    * ( 0.88 ) +
	( energy >=13 && energy < 18  ) * (abs(eta) > 1.95 && abs(eta) < 2.50) * (  0.6 ) +
	( energy >=13 && energy < 18  ) * (abs(eta) <= 1.95 && abs(eta) > 1.22) * (  0.8 ) +
	( energy >=13 && energy < 18  ) * (abs(eta) <= 1.22 && abs(eta) > 1.1 ) * ( 0.68 ) +
	( energy >=13 && energy < 18  ) * (abs(eta) <= 1.1 && abs(eta) > 0.91 ) * ( 0.84 ) +
	( energy >=13 && energy < 18  ) * (abs(eta) <= 0.91 && abs(eta) > 0.69) * ( 0.88 ) +
	( energy >=13 && energy < 18  ) * (abs(eta) <= 0.69)                    * (  0.9 ) +
	( energy >=18 && energy < 23  ) * (abs(eta) > 1.95 && abs(eta) < 2.50)  * (0.64 ) +
	( energy >=18 && energy < 23  ) * (abs(eta) <= 1.95 && abs(eta) > 1.22) * (0.82 ) +
	( energy >=18 && energy < 23  ) * (abs(eta) <= 1.22 && abs(eta) > 1.1 ) * ( 0.7 ) +
	( energy >=18 && energy < 23  ) * (abs(eta) <= 1.1 && abs(eta) > 0.91 ) * (0.84 ) +
	( energy >=18 && energy < 23  ) * (abs(eta) <= 0.91 && abs(eta) > 0.69) * ( 0.9 ) +
	( energy >=18 && energy < 23  ) * (abs(eta) <= 0.69)                    * (0.92 ) +
	( energy >= 23 && energy < 28  ) * (abs(eta) > 1.95 && abs(eta) < 2.50) * (0.64 ) +
	( energy >= 23 && energy < 28  ) * (abs(eta) <= 1.95 && abs(eta) > 1.22) * (0.86 ) +
	( energy >= 23 && energy < 28  ) * (abs(eta) <= 1.22 && abs(eta) > 1.1 ) * (0.74 ) +
	( energy >= 23 && energy < 28  ) * (abs(eta) <= 1.1 && abs(eta) > 0.91 ) * (0.87 ) +
	( energy >= 23 && energy < 28  ) * (abs(eta) <= 0.91 && abs(eta) > 0.69) * (0.91 ) +
	( energy >= 23 && energy < 28  ) * (abs(eta) <= 0.69)                    * (0.94 ) +
	( energy >=28 && energy < 35  ) * (abs(eta) > 1.95 && abs(eta) < 2.50)   * (0.67 ) +
	( energy >=28 && energy < 35  ) * (abs(eta) <= 1.95 && abs(eta) > 1.22) * (0.88 ) +
	( energy >=28 && energy < 35  ) * (abs(eta) <= 1.22 && abs(eta) > 1.1 ) * (0.78 ) +
	( energy >=28 && energy < 35  ) * (abs(eta) <= 1.1 && abs(eta) > 0.91 ) * ( 0.9 ) +
	( energy >=28 && energy < 35  ) * (abs(eta) <= 0.91 && abs(eta) > 0.69) * (0.94 ) +
	( energy >=28 && energy < 35  ) * (abs(eta) <= 0.69)                    * (0.94 ) +
	( energy >=35 && energy < 45  ) * (abs(eta) > 1.95 && abs(eta) < 2.50)  * (0.68 ) +
	( energy >=35 && energy < 45  ) * (abs(eta) <= 1.95 && abs(eta) > 1.22) * ( 0.9 ) +
	( energy >=35 && energy < 45  ) * (abs(eta) <= 1.22 && abs(eta) > 1.1 ) * (0.86 ) +
	( energy >=35 && energy < 45  ) * (abs(eta) <= 1.1 && abs(eta) > 0.91 ) * (0.92 ) +
	( energy >=35 && energy < 45  ) * (abs(eta) <= 0.91 && abs(eta) > 0.69) * (0.94 ) +
	( energy >=35 && energy < 45  ) * (abs(eta) <= 0.69)                    * (0.96 ) +
	( energy >=45 && energy < 80  ) * (abs(eta) > 1.95 && abs(eta) < 2.50)  * (  0.7 ) +
	( energy >=45 && energy < 80  ) * (abs(eta) <= 1.95 && abs(eta) > 1.22) * ( 0.92 ) +
	( energy >=45 && energy < 80  ) * (abs(eta) <= 1.22 && abs(eta) > 1.1 ) * (  0.8 ) +
	( energy >=45 && energy < 80  ) * (abs(eta) <= 1.1 && abs(eta) > 0.91 ) * ( 0.94 ) +
	( energy >=45 && energy < 80  ) * (abs(eta) <= 0.91 && abs(eta) > 0.69) * ( 0.96 ) +
	( energy >=45 && energy < 80  ) * (abs(eta) <= 0.69)                    * ( 0.97 ) +
	( energy >=80 && energy < 200  ) * (abs(eta) > 1.95 && abs(eta) < 2.50) * (0.68 ) +
	( energy >=80 && energy < 200  ) * (abs(eta) <= 1.95 && abs(eta) > 1.22) * (0.96 ) +
	( energy >=80 && energy < 200  ) * (abs(eta) <= 1.22 && abs(eta) > 1.1 ) * (0.84 ) +
	( energy >=80 && energy < 200  ) * (abs(eta) <= 1.1 && abs(eta) > 0.91 ) * (0.94 ) +
	( energy >=80 && energy < 200  ) * (abs(eta) <= 0.91 && abs(eta) > 0.69) * (0.98 ) +
	( energy >=80 && energy < 200  ) * (abs(eta) <= 0.69)                    * (0.98 ) +
	( energy >=200 && energy < 400  ) * (abs(eta) > 1.95 && abs(eta) < 2.50) * ( 0.68 ) +
	( energy >=200 && energy < 400  ) * (abs(eta) <= 1.95 && abs(eta) > 1.22) * ( 0.97 ) +
	( energy >=200 && energy < 400  ) * (abs(eta) <= 1.22 && abs(eta) > 1.1 ) * ( 0.86 ) +
	( energy >=200 && energy < 400  ) * (abs(eta) <= 1.1 && abs(eta) > 0.91 ) * ( 0.96 ) +
	( energy >=200 && energy < 400  ) * (abs(eta) <= 0.91 && abs(eta) > 0.69) * ( 0.98 ) +
	( energy >=200 && energy < 400  ) * (abs(eta) <= 0.69)                    * ( 0.98 ) +
	( energy >=400  ) * (abs(eta) > 1.95 && abs(eta) < 2.50)  * (0.68 ) +
	( energy >=400  ) * (abs(eta) <= 1.95 && abs(eta) > 1.22) * (0.96 ) +
	( energy >=400  ) * (abs(eta) <= 1.22 && abs(eta) > 1.1 ) * (0.82 ) +
	( energy >=400  ) * (abs(eta) <= 1.1 && abs(eta) > 0.91 ) * (0.96 ) +
	( energy >=400  ) * (abs(eta) <= 0.91 && abs(eta) > 0.69) * (0.98 ) +
	( energy >=400  ) * (abs(eta) <= 0.69)                    * (0.98 )
    }
}

####################
# Electron isolation
####################

module Isolation ElectronIsolation {
    set CandidateInputArray ElectronEfficiency/electrons
    set IsolationInputArray EFlowMerger/eflow

    set OutputArray electrons

    set DeltaRMax 0.1

    set PTMin 0.5

    set PTRatioMax 0.2
}

#################
# Muon efficiency
#################

module Efficiency MuonEfficiency {
    set InputArray MuonTrackFilter/muons
    set OutputArray muons

    # set EfficiencyFormula {efficiency as a function of eta and pt}

    set EfficiencyFormula {
	(energy < 2.5 )     * (0.00) +
	(energy>=2.5  )     * (0.999)
    }
}

################
# Muon isolation
################

module Isolation MuonIsolation {
    set CandidateInputArray MuonEfficiency/muons
    set IsolationInputArray EFlowMerger/eflow

    set OutputArray muons

    set DeltaRMax 0.1

    set PTMin 0.5

    set PTRatioMax 0.2
}



###################
# Missing ET merger
###################

module Merger MissingET {
    # add InputArray InputArray
    add InputArray EFlowMerger/eflow
    set MomentumOutputArray momentum
}


##################
# Scalar HT merger
##################

module Merger ScalarHT {
    # add InputArray InputArray
    add InputArray EFlowMerger/eflow
    set EnergyOutputArray energy
}
######################
# EFlowFilter (UniqueObjectFinder)
######################
module UniqueObjectFinder UniqueObjectFinder {
    add InputArray PhotonIsolation/photons photons
    add InputArray ElectronIsolation/electrons electrons
    add InputArray MuonIsolation/muons muons
    add InputArray EFlowMerger/eflow eflow
}

#################
# Neutrino Filter
#################

module PdgCodeFilter NeutrinoFilter {

    set InputArray Delphes/stableParticles
    set OutputArray filteredParticles

    set PTMin 0.0

    add PdgCode {12}
    add PdgCode {14}
    add PdgCode {16}
    add PdgCode {-12}
    add PdgCode {-14}
    add PdgCode {-16}

}


#####################
# MC truth jet finder
#####################

module FastJetFinder GenJetFinder {
    set InputArray NeutrinoFilter/filteredParticles

    set OutputArray jets

    # algorithm: 1 CDFJetClu, 2 MidPoint, 3 SIScone, 4 kt, 5 Cambridge/Aachen, 6 antikt, 7 anti-kt with winner-take-all axis (for N-subjettiness), 8 N-jettiness, 9 Valencia
    set JetAlgorithm 9
    set ParameterR 0.5

    set JetPTMin 20.0
}

#########################
# Gen Missing ET merger
########################

module Merger GenMissingET {
    # add InputArray InputArray
    add InputArray NeutrinoFilter/filteredParticles
    set MomentumOutputArray momentum
}



############
# Jet finder
############

module FastJetFinder FastJetFinderKt {
    #  set InputArray Calorimeter/towers
    set InputArray EFlowMerger/eflow

    set OutputArray KTjets

    # algorithm: 1 CDFJetClu, 2 MidPoint, 3 SIScone, 4 kt, 5 Cambridge/Aachen, 6 antikt, 7 anti-kt with winner-take-all axis (for N-subjettiness), 8 N-jettiness, 9 Valencia
    set JetAlgorithm 4
    set ParameterR 0.5

    set JetPTMin 20.0
}

################
# Jet finder VLC
################


# --- inlined from MuonCollider/MuonColliderDet_JetReco.tcl (Delphes 7e6c201093) ---
############
# Jet finder VLC
############
#R02 N2
module FastJetFinder FastJetFinderVLC_R02_N2 {
    #  set InputArray Calorimeter/towers
    set InputArray EFlowFilter/eflow

    set OutputArray VLCjetsR02N2

    # algorithm: 1 CDFJetClu, 2 MidPoint, 3 SIScone, 4 kt, 5 Cambridge/Aachen, 6 antikt, 7 anti-kt with winner-take-all axis (for N-subjettiness), 8 N-jettiness, 9 Valencia
    set NJets 2
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 0.2
    set Beta 1.0
    set Gamma 1.0

    set JetPTMin 20.0
}
#R02 N3
module FastJetFinder FastJetFinderVLC_R02_N3 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR02N3
    set NJets 3
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 0.2
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R02 N4
module FastJetFinder FastJetFinderVLC_R02_N4 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR02N4
    set NJets 4
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 0.2
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R02 N5
module FastJetFinder FastJetFinderVLC_R02_N5 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR02N5
    set NJets 5
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 0.2
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R02 N6
module FastJetFinder FastJetFinderVLC_R02_N6 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR02N6
    set NJets 6
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 0.2
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R05 N2
module FastJetFinder FastJetFinderVLC_R05_N2 {
    #  set InputArray Calorimeter/towers
    set InputArray EFlowFilter/eflow

    set OutputArray VLCjetsR05N2

    # algorithm: 1 CDFJetClu, 2 MidPoint, 3 SIScone, 4 kt, 5 Cambridge/Aachen, 6 antikt, 7 anti-kt with winner-take-all axis (for N-subjettiness), 8 N-jettiness, 9 Valencia
    set NJets 2
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 0.5
    set Beta 1.0
    set Gamma 1.0

    set JetPTMin 20.0
}
#R05 N3
module FastJetFinder FastJetFinderVLC_R05_N3 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR05N3
    set NJets 3
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 0.5
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R05 N4
module FastJetFinder FastJetFinderVLC_R05_N4 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR05N4
    set NJets 4
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 0.5
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R05 N5
module FastJetFinder FastJetFinderVLC_R05_N5 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR05N5
    set NJets 5
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 0.5
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R05 N6
module FastJetFinder FastJetFinderVLC_R05_N6 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR05N6
    set NJets 6
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 0.5
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R07 N2
module FastJetFinder FastJetFinderVLC_R07_N2 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR07N2
    set NJets 2
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 0.7
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R07 N3
module FastJetFinder FastJetFinderVLC_R07_N3 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR07N3
    set NJets 3
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 0.7
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R07 N4
module FastJetFinder FastJetFinderVLC_R07_N4 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR07N4
    set NJets 4
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 0.7
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R07 N5
module FastJetFinder FastJetFinderVLC_R07_N5 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR07N5
    set NJets 5
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 0.7
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R07 N6
module FastJetFinder FastJetFinderVLC_R07_N6 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR07N6
    set NJets 6
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 0.7
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}

#R10N2
module FastJetFinder FastJetFinderVLC_R10_N2 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR10N2
    set NJets 2
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 1.0
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R10 N3
module FastJetFinder FastJetFinderVLC_R10_N3 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR10N3
    set NJets 3
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 1.0
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R10 N4
module FastJetFinder FastJetFinderVLC_R10_N4 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR10N4
    set NJets 4
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 1.0
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R10 N5
module FastJetFinder FastJetFinderVLC_R10_N5 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR10N5
    set NJets 5
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 1.0
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R10 N6
module FastJetFinder FastJetFinderVLC_R10_N6 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR10N6
    set NJets 6
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 1.0
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}

#R12 N2
module FastJetFinder FastJetFinderVLC_R12_N2 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR12N2
    set NJets 2
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 1.2
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R12 N3
module FastJetFinder FastJetFinderVLC_R12_N3 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR12N3
    set NJets 3
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 1.2
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R12 N4
module FastJetFinder FastJetFinderVLC_R12_N4 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR12N4
    set NJets 4
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 1.2
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R12 N5
module FastJetFinder FastJetFinderVLC_R12_N5 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR12N5
    set NJets 5
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 1.2
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R12 N6
module FastJetFinder FastJetFinderVLC_R12_N6 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR12N6
    set NJets 6
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 1.2
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}


#R15 N2
module FastJetFinder FastJetFinderVLC_R15_N2 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR15N2
    set NJets 2
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 1.5
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R15 N3
module FastJetFinder FastJetFinderVLC_R15_N3 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR15N3
    set NJets 3
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 1.5
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R15 N4
module FastJetFinder FastJetFinderVLC_R15_N4 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR15N4
    set NJets 4
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 1.5
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R15 N5
module FastJetFinder FastJetFinderVLC_R15_N5 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR15N5
    set NJets 5
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 1.5
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}
#R15 N6
module FastJetFinder FastJetFinderVLC_R15_N6 {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR15N6
    set NJets 6
    set ExclusiveClustering true
    set JetAlgorithm 9
    set ParameterR 1.5
    set Beta 1.0
    set Gamma 1.0
    set JetPTMin 20.0
}

########################
# inclusive clustering
# as means of comparison
########################
#R02
module FastJetFinder FastJetFinderVLC_R02_inclusive {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR02_inclusive
    set ExclusiveClustering false
    set JetAlgorithm 9
    set ParameterR 0.2
    set Beta 1.0
    set Gamma 1.0

    set ComputeNsubjettiness 1
    set AxisMode 4

    set ComputeSoftDrop 1
    set BetaSoftDrop 0.0
    set SymmetryCutSoftDrop 0.1
    set R0SoftDrop 0.2

    set JetPTMin 20.0





}
#R05
module FastJetFinder FastJetFinderVLC_R05_inclusive {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR05_inclusive
    set ExclusiveClustering false
    set JetAlgorithm 9
    set ParameterR 0.5
    set Beta 1.0
    set Gamma 1.0
    set ComputeNsubjettiness 1
    set AxisMode 4

    set ComputeSoftDrop 1
    set BetaSoftDrop 0.0
    set SymmetryCutSoftDrop 0.1
    set R0SoftDrop 0.5
    set JetPTMin 20.0
}
#R07
module FastJetFinder FastJetFinderVLC_R07_inclusive {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR07_inclusive
    set ExclusiveClustering false
    set JetAlgorithm 9
    set ParameterR 0.7
    set Beta 1.0
    set Gamma 1.0
    set ComputeNsubjettiness 1
    set AxisMode 4

    set ComputeSoftDrop 1
    set BetaSoftDrop 0.0
    set SymmetryCutSoftDrop 0.1
    set R0SoftDrop 0.7
    set JetPTMin 20.0
}
#R10
module FastJetFinder FastJetFinderVLC_R10_inclusive {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR10_inclusive
    set ExclusiveClustering false
    set JetAlgorithm 9
    set ParameterR 1.0
    set Beta 1.0
    set Gamma 1.0
    set ComputeNsubjettiness 1
    set AxisMode 4

    set ComputeSoftDrop 1
    set BetaSoftDrop 0.0
    set SymmetryCutSoftDrop 0.1
    set R0SoftDrop 1.0
    set JetPTMin 20.0
}
#R12
module FastJetFinder FastJetFinderVLC_R12_inclusive {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR12_inclusive
    set ExclusiveClustering false
    set JetAlgorithm 9
    set ParameterR 1.2
    set Beta 1.0
    set Gamma 1.0
    set ComputeNsubjettiness 1
    set AxisMode 4

    set ComputeSoftDrop 1
    set BetaSoftDrop 0.0
    set SymmetryCutSoftDrop 0.1
    set R0SoftDrop 1.2
    set JetPTMin 20.0
}
#R15
module FastJetFinder FastJetFinderVLC_R15_inclusive {
    set InputArray EFlowFilter/eflow
    set OutputArray VLCjetsR15_inclusive
    set ExclusiveClustering false
    set JetAlgorithm 9
    set ParameterR 1.5
    set Beta 1.0
    set Gamma 1.0
    set ComputeNsubjettiness 1
    set AxisMode 4

    set ComputeSoftDrop 1
    set BetaSoftDrop 0.0
    set SymmetryCutSoftDrop 0.1
    set R0SoftDrop 1.5

    set JetPTMin 20.0
}


#########################################
# Jet Momentum Smearing to mimick overlay
#########################################


# --- inlined from MuonCollider/MuonColliderDet_JetSmearing.tcl (Delphes 7e6c201093) ---
module MomentumSmearing JetMomentumSmearing_VLCR02N2 {
    set InputArray  FastJetFinderVLC_R02_N2/VLCjetsR02N2
    set OutputArray JER_VLCjetsR02N2

     # Resolution given in dpT/pT.
    set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR02N3 {
 set InputArray  FastJetFinderVLC_R02_N3/VLCjetsR02N3
  set OutputArray JER_VLCjetsR02N3
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR02N4 {
 set InputArray  FastJetFinderVLC_R02_N4/VLCjetsR02N4
  set OutputArray JER_VLCjetsR02N4
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR02N5 {
 set InputArray  FastJetFinderVLC_R02_N5/VLCjetsR02N5
  set OutputArray JER_VLCjetsR02N5
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR02N6 {
 set InputArray  FastJetFinderVLC_R02_N6/VLCjetsR02N6
  set OutputArray JER_VLCjetsR02N6
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR02_inclusive {
 set InputArray  FastJetFinderVLC_R02_inclusive/VLCjetsR02_inclusive
  set OutputArray JER_VLCjetsR02_inclusive
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR05N2 {
    set InputArray  FastJetFinderVLC_R05_N2/VLCjetsR05N2
    set OutputArray JER_VLCjetsR05N2

     # Resolution given in dpT/pT.
    set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR05N3 {
 set InputArray  FastJetFinderVLC_R05_N3/VLCjetsR05N3
  set OutputArray JER_VLCjetsR05N3
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR05N4 {
 set InputArray  FastJetFinderVLC_R05_N4/VLCjetsR05N4
  set OutputArray JER_VLCjetsR05N4
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR05N5 {
 set InputArray  FastJetFinderVLC_R05_N5/VLCjetsR05N5
  set OutputArray JER_VLCjetsR05N5
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR05N6 {
 set InputArray  FastJetFinderVLC_R05_N6/VLCjetsR05N6
  set OutputArray JER_VLCjetsR05N6
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR05_inclusive {
 set InputArray  FastJetFinderVLC_R05_inclusive/VLCjetsR05_inclusive
  set OutputArray JER_VLCjetsR05_inclusive
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR07N2 {
 set InputArray  FastJetFinderVLC_R07_N2/VLCjetsR07N2
  set OutputArray JER_VLCjetsR07N2
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR07N3 {
 set InputArray  FastJetFinderVLC_R07_N3/VLCjetsR07N3
  set OutputArray JER_VLCjetsR07N3
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR07N4 {
 set InputArray  FastJetFinderVLC_R07_N4/VLCjetsR07N4
  set OutputArray JER_VLCjetsR07N4
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR07N5 {
 set InputArray  FastJetFinderVLC_R07_N5/VLCjetsR07N5
  set OutputArray JER_VLCjetsR07N5
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR07N6 {
 set InputArray  FastJetFinderVLC_R07_N6/VLCjetsR07N6
  set OutputArray JER_VLCjetsR07N6
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR07_inclusive {
 set InputArray  FastJetFinderVLC_R07_inclusive/VLCjetsR07_inclusive
  set OutputArray JER_VLCjetsR07_inclusive
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR10N2 {
 set InputArray  FastJetFinderVLC_R10_N2/VLCjetsR10N2
  set OutputArray JER_VLCjetsR10N2
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR10N3 {
 set InputArray  FastJetFinderVLC_R10_N3/VLCjetsR10N3
  set OutputArray JER_VLCjetsR10N3
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR10N4 {
 set InputArray  FastJetFinderVLC_R10_N4/VLCjetsR10N4
  set OutputArray JER_VLCjetsR10N4
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR10N5 {
 set InputArray  FastJetFinderVLC_R10_N5/VLCjetsR10N5
  set OutputArray JER_VLCjetsR10N5
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR10N6 {
 set InputArray  FastJetFinderVLC_R10_N6/VLCjetsR10N6
  set OutputArray JER_VLCjetsR10N6
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR10_inclusive {
 set InputArray  FastJetFinderVLC_R10_inclusive/VLCjetsR10_inclusive
  set OutputArray JER_VLCjetsR10_inclusive
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR12N2 {
 set InputArray  FastJetFinderVLC_R12_N2/VLCjetsR12N2
  set OutputArray JER_VLCjetsR12N2
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR12N3 {
 set InputArray  FastJetFinderVLC_R12_N3/VLCjetsR12N3
  set OutputArray JER_VLCjetsR12N3
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR12N4 {
 set InputArray  FastJetFinderVLC_R12_N4/VLCjetsR12N4
  set OutputArray JER_VLCjetsR12N4
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR12N5 {
 set InputArray  FastJetFinderVLC_R12_N5/VLCjetsR12N5
  set OutputArray JER_VLCjetsR12N5
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR12N6 {
 set InputArray  FastJetFinderVLC_R12_N6/VLCjetsR12N6
  set OutputArray JER_VLCjetsR12N6
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR12_inclusive {
 set InputArray  FastJetFinderVLC_R12_inclusive/VLCjetsR12_inclusive
  set OutputArray JER_VLCjetsR12_inclusive
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR15N2 {
 set InputArray  FastJetFinderVLC_R15_N2/VLCjetsR15N2
  set OutputArray JER_VLCjetsR15N2
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR15N3 {
 set InputArray  FastJetFinderVLC_R15_N3/VLCjetsR15N3
  set OutputArray JER_VLCjetsR15N3
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR15N4 {
 set InputArray  FastJetFinderVLC_R15_N4/VLCjetsR15N4
  set OutputArray JER_VLCjetsR15N4
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR15N5 {
 set InputArray  FastJetFinderVLC_R15_N5/VLCjetsR15N5
  set OutputArray JER_VLCjetsR15N5
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR15N6 {
 set InputArray  FastJetFinderVLC_R15_N6/VLCjetsR15N6
  set OutputArray JER_VLCjetsR15N6
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}
module MomentumSmearing JetMomentumSmearing_VLCR15_inclusive {
 set InputArray  FastJetFinderVLC_R15_inclusive/VLCjetsR15_inclusive
  set OutputArray JER_VLCjetsR15_inclusive
  set ResolutionFormula { (abs(eta) < 0.76) * ( 0.02 ) + (abs(eta) >= 0.76 ) * (0.05) }
}



########################
# Jet Flavor Association
########################

# --- inlined from MuonCollider/MuonColliderDet_JetFlavorAssociation.tcl (Delphes 7e6c201093) ---
module JetFlavorAssociation JetFlavorAssociation_R02N2 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR02N2/JER_VLCjetsR02N2

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R02N3 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR02N3/JER_VLCjetsR02N3

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R02N4 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR02N4/JER_VLCjetsR02N4

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R02N5 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR02N5/JER_VLCjetsR02N5

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R02N6 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR02N6/JER_VLCjetsR02N6

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}

module JetFlavorAssociation JetFlavorAssociation_R05N2 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR05N2/JER_VLCjetsR05N2

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R05N3 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR05N3/JER_VLCjetsR05N3

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R05N4 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR05N4/JER_VLCjetsR05N4

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R05N5 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR05N5/JER_VLCjetsR05N5

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R05N6 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR05N6/JER_VLCjetsR05N6

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}

#R07
module JetFlavorAssociation JetFlavorAssociation_R07N2 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR07N2/JER_VLCjetsR07N2

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R07N3 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR07N3/JER_VLCjetsR07N3

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R07N4 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR07N4/JER_VLCjetsR07N4

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R07N5 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR07N5/JER_VLCjetsR07N5

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R07N6 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR07N6/JER_VLCjetsR07N6

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}


#R10
module JetFlavorAssociation JetFlavorAssociation_R10N2 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR10N2/JER_VLCjetsR10N2

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R10N3 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR10N3/JER_VLCjetsR10N3

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R10N4 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR10N4/JER_VLCjetsR10N4

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R10N5 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR10N5/JER_VLCjetsR10N5

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R10N6 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR10N6/JER_VLCjetsR10N6

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}


# R 12
module JetFlavorAssociation JetFlavorAssociation_R12N2 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR12N2/JER_VLCjetsR12N2

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R12N3 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR12N3/JER_VLCjetsR12N3

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R12N4 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR12N4/JER_VLCjetsR12N4

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R12N5 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR12N5/JER_VLCjetsR12N5

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R12N6 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR12N6/JER_VLCjetsR12N6

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}

# R15
module JetFlavorAssociation JetFlavorAssociation_R15N2 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR15N2/JER_VLCjetsR15N2

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R15N3 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR15N3/JER_VLCjetsR15N3

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R15N4 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR15N4/JER_VLCjetsR15N4

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R15N5 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR15N5/JER_VLCjetsR15N5

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R15N6 {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR15N6/JER_VLCjetsR15N6

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}

module JetFlavorAssociation JetFlavorAssociation_R02_inclusive {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR02_inclusive/JER_VLCjetsR02_inclusive

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R05_inclusive {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR05_inclusive/JER_VLCjetsR05_inclusive

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R07_inclusive {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR07_inclusive/JER_VLCjetsR07_inclusive

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R10_inclusive {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR10_inclusive/JER_VLCjetsR10_inclusive

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R12_inclusive {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR12_inclusive/JER_VLCjetsR12_inclusive

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}
module JetFlavorAssociation JetFlavorAssociation_R15_inclusive {

    set PartonInputArray Delphes/partons
    set ParticleInputArray Delphes/allParticles
    set ParticleLHEFInputArray Delphes/allParticlesLHEF
    set JetInputArray JetMomentumSmearing_VLCR15_inclusive/JER_VLCjetsR15_inclusive

    set DeltaR 0.5
    set PartonPTMin 1.0
    set PartonEtaMax 2.5

}

###########
# b-tagging
###########
# based on CLICdp-Note-2014-002

# --- inlined from MuonCollider/MuonColliderDet_BTagging.tcl (Delphes 7e6c201093) ---
module BTagging BTagging_WP50_R02N2 {
	set JetInputArray JetMomentumSmearing_VLCR02N2/JER_VLCjetsR02N2
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}

module BTagging BTagging_WP70_R02N2 {
	set JetInputArray JetMomentumSmearing_VLCR02N2/JER_VLCjetsR02N2
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R02N2 {
	set JetInputArray JetMomentumSmearing_VLCR02N2/JER_VLCjetsR02N2
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R02N3 {
	set JetInputArray JetMomentumSmearing_VLCR02N3/JER_VLCjetsR02N3
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R02N3 {
	set JetInputArray JetMomentumSmearing_VLCR02N3/JER_VLCjetsR02N3
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R02N3 {
	set JetInputArray JetMomentumSmearing_VLCR02N3/JER_VLCjetsR02N3
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R02N4 {
	set JetInputArray JetMomentumSmearing_VLCR02N4/JER_VLCjetsR02N4
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R02N4 {
	set JetInputArray JetMomentumSmearing_VLCR02N4/JER_VLCjetsR02N4
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R02N4 {
	set JetInputArray JetMomentumSmearing_VLCR02N4/JER_VLCjetsR02N4
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R02N5 {
	set JetInputArray JetMomentumSmearing_VLCR02N5/JER_VLCjetsR02N5
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R02N5 {
	set JetInputArray JetMomentumSmearing_VLCR02N5/JER_VLCjetsR02N5
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R02N5 {
	set JetInputArray JetMomentumSmearing_VLCR02N5/JER_VLCjetsR02N5
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R02N6 {
	set JetInputArray JetMomentumSmearing_VLCR02N6/JER_VLCjetsR02N6
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R02N6 {
	set JetInputArray JetMomentumSmearing_VLCR02N6/JER_VLCjetsR02N6
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R02N6 {
	set JetInputArray JetMomentumSmearing_VLCR02N6/JER_VLCjetsR02N6
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}

module BTagging BTagging_WP50_R05N2 {
	set JetInputArray JetMomentumSmearing_VLCR05N2/JER_VLCjetsR05N2
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R05N2 {
	set JetInputArray JetMomentumSmearing_VLCR05N2/JER_VLCjetsR05N2
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R05N2 {
	set JetInputArray JetMomentumSmearing_VLCR05N2/JER_VLCjetsR05N2
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R05N3 {
	set JetInputArray JetMomentumSmearing_VLCR05N3/JER_VLCjetsR05N3
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R05N3 {
	set JetInputArray JetMomentumSmearing_VLCR05N3/JER_VLCjetsR05N3
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R05N3 {
	set JetInputArray JetMomentumSmearing_VLCR05N3/JER_VLCjetsR05N3
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R05N4 {
	set JetInputArray JetMomentumSmearing_VLCR05N4/JER_VLCjetsR05N4
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R05N4 {
	set JetInputArray JetMomentumSmearing_VLCR05N4/JER_VLCjetsR05N4
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R05N4 {
	set JetInputArray JetMomentumSmearing_VLCR05N4/JER_VLCjetsR05N4
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R05N5 {
	set JetInputArray JetMomentumSmearing_VLCR05N5/JER_VLCjetsR05N5
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R05N5 {
	set JetInputArray JetMomentumSmearing_VLCR05N5/JER_VLCjetsR05N5
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R05N5 {
	set JetInputArray JetMomentumSmearing_VLCR05N5/JER_VLCjetsR05N5
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R05N6 {
	set JetInputArray JetMomentumSmearing_VLCR05N6/JER_VLCjetsR05N6
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R05N6 {
	set JetInputArray JetMomentumSmearing_VLCR05N6/JER_VLCjetsR05N6
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R05N6 {
	set JetInputArray JetMomentumSmearing_VLCR05N6/JER_VLCjetsR05N6
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R07N2 {
	set JetInputArray JetMomentumSmearing_VLCR07N2/JER_VLCjetsR07N2
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R07N2 {
	set JetInputArray JetMomentumSmearing_VLCR07N2/JER_VLCjetsR07N2
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R07N2 {
	set JetInputArray JetMomentumSmearing_VLCR07N2/JER_VLCjetsR07N2
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R07N3 {
	set JetInputArray JetMomentumSmearing_VLCR07N3/JER_VLCjetsR07N3
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R07N3 {
	set JetInputArray JetMomentumSmearing_VLCR07N3/JER_VLCjetsR07N3
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R07N3 {
	set JetInputArray JetMomentumSmearing_VLCR07N3/JER_VLCjetsR07N3
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R07N4 {
	set JetInputArray JetMomentumSmearing_VLCR07N4/JER_VLCjetsR07N4
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R07N4 {
	set JetInputArray JetMomentumSmearing_VLCR07N4/JER_VLCjetsR07N4
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R07N4 {
	set JetInputArray JetMomentumSmearing_VLCR07N4/JER_VLCjetsR07N4
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R07N5 {
	set JetInputArray JetMomentumSmearing_VLCR07N5/JER_VLCjetsR07N5
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R07N5 {
	set JetInputArray JetMomentumSmearing_VLCR07N5/JER_VLCjetsR07N5
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R07N5 {
	set JetInputArray JetMomentumSmearing_VLCR07N5/JER_VLCjetsR07N5
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R07N6 {
	set JetInputArray JetMomentumSmearing_VLCR07N6/JER_VLCjetsR07N6
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R07N6 {
	set JetInputArray JetMomentumSmearing_VLCR07N6/JER_VLCjetsR07N6
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R07N6 {
	set JetInputArray JetMomentumSmearing_VLCR07N6/JER_VLCjetsR07N6
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R10N2 {
	set JetInputArray JetMomentumSmearing_VLCR10N2/JER_VLCjetsR10N2
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R10N2 {
	set JetInputArray JetMomentumSmearing_VLCR10N2/JER_VLCjetsR10N2
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R10N2 {
	set JetInputArray JetMomentumSmearing_VLCR10N2/JER_VLCjetsR10N2
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R10N3 {
	set JetInputArray JetMomentumSmearing_VLCR10N3/JER_VLCjetsR10N3
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R10N3 {
	set JetInputArray JetMomentumSmearing_VLCR10N3/JER_VLCjetsR10N3
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R10N3 {
	set JetInputArray JetMomentumSmearing_VLCR10N3/JER_VLCjetsR10N3
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R10N4 {
	set JetInputArray JetMomentumSmearing_VLCR10N4/JER_VLCjetsR10N4
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R10N4 {
	set JetInputArray JetMomentumSmearing_VLCR10N4/JER_VLCjetsR10N4
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R10N4 {
	set JetInputArray JetMomentumSmearing_VLCR10N4/JER_VLCjetsR10N4
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R10N5 {
	set JetInputArray JetMomentumSmearing_VLCR10N5/JER_VLCjetsR10N5
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R10N5 {
	set JetInputArray JetMomentumSmearing_VLCR10N5/JER_VLCjetsR10N5
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R10N5 {
	set JetInputArray JetMomentumSmearing_VLCR10N5/JER_VLCjetsR10N5
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R10N6 {
	set JetInputArray JetMomentumSmearing_VLCR10N6/JER_VLCjetsR10N6
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R10N6 {
	set JetInputArray JetMomentumSmearing_VLCR10N6/JER_VLCjetsR10N6
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R10N6 {
	set JetInputArray JetMomentumSmearing_VLCR10N6/JER_VLCjetsR10N6
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R12N2 {
	set JetInputArray JetMomentumSmearing_VLCR12N2/JER_VLCjetsR12N2
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R12N2 {
	set JetInputArray JetMomentumSmearing_VLCR12N2/JER_VLCjetsR12N2
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R12N2 {
	set JetInputArray JetMomentumSmearing_VLCR12N2/JER_VLCjetsR12N2
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R12N3 {
	set JetInputArray JetMomentumSmearing_VLCR12N3/JER_VLCjetsR12N3
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R12N3 {
	set JetInputArray JetMomentumSmearing_VLCR12N3/JER_VLCjetsR12N3
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R12N3 {
	set JetInputArray JetMomentumSmearing_VLCR12N3/JER_VLCjetsR12N3
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R12N4 {
	set JetInputArray JetMomentumSmearing_VLCR12N4/JER_VLCjetsR12N4
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R12N4 {
	set JetInputArray JetMomentumSmearing_VLCR12N4/JER_VLCjetsR12N4
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R12N4 {
	set JetInputArray JetMomentumSmearing_VLCR12N4/JER_VLCjetsR12N4
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R12N5 {
	set JetInputArray JetMomentumSmearing_VLCR12N5/JER_VLCjetsR12N5
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R12N5 {
	set JetInputArray JetMomentumSmearing_VLCR12N5/JER_VLCjetsR12N5
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R12N5 {
	set JetInputArray JetMomentumSmearing_VLCR12N5/JER_VLCjetsR12N5
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R12N6 {
	set JetInputArray JetMomentumSmearing_VLCR12N6/JER_VLCjetsR12N6
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R12N6 {
	set JetInputArray JetMomentumSmearing_VLCR12N6/JER_VLCjetsR12N6
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R12N6 {
	set JetInputArray JetMomentumSmearing_VLCR12N6/JER_VLCjetsR12N6
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R15N2 {
	set JetInputArray JetMomentumSmearing_VLCR15N2/JER_VLCjetsR15N2
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R15N2 {
	set JetInputArray JetMomentumSmearing_VLCR15N2/JER_VLCjetsR15N2
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R15N2 {
	set JetInputArray JetMomentumSmearing_VLCR15N2/JER_VLCjetsR15N2
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R15N3 {
	set JetInputArray JetMomentumSmearing_VLCR15N3/JER_VLCjetsR15N3
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R15N3 {
	set JetInputArray JetMomentumSmearing_VLCR15N3/JER_VLCjetsR15N3
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R15N3 {
	set JetInputArray JetMomentumSmearing_VLCR15N3/JER_VLCjetsR15N3
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R15N4 {
	set JetInputArray JetMomentumSmearing_VLCR15N4/JER_VLCjetsR15N4
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R15N4 {
	set JetInputArray JetMomentumSmearing_VLCR15N4/JER_VLCjetsR15N4
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R15N4 {
	set JetInputArray JetMomentumSmearing_VLCR15N4/JER_VLCjetsR15N4
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R15N5 {
	set JetInputArray JetMomentumSmearing_VLCR15N5/JER_VLCjetsR15N5
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R15N5 {
	set JetInputArray JetMomentumSmearing_VLCR15N5/JER_VLCjetsR15N5
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R15N5 {
	set JetInputArray JetMomentumSmearing_VLCR15N5/JER_VLCjetsR15N5
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R15N6 {
	set JetInputArray JetMomentumSmearing_VLCR15N6/JER_VLCjetsR15N6
	set BitNumber 0
	# --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
}
module BTagging BTagging_WP70_R15N6 {
	set JetInputArray JetMomentumSmearing_VLCR15N6/JER_VLCjetsR15N6
	set BitNumber 1
	# --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R15N6 {
	set JetInputArray JetMomentumSmearing_VLCR15N6/JER_VLCjetsR15N6
	set BitNumber 2
	# --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}

########################
# inclusive clustering
########################

module BTagging BTagging_WP50_R02_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR02_inclusive/JER_VLCjetsR02_inclusive
 set BitNumber 0
 # --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
 }
module BTagging BTagging_WP70_R02_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR02_inclusive/JER_VLCjetsR02_inclusive
 set BitNumber 1
 # --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R02_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR02_inclusive/JER_VLCjetsR02_inclusive
 set BitNumber 2
 # --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R05_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR05_inclusive/JER_VLCjetsR05_inclusive
 set BitNumber 0
 # --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
 }
module BTagging BTagging_WP70_R05_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR05_inclusive/JER_VLCjetsR05_inclusive
 set BitNumber 1
 # --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R05_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR05_inclusive/JER_VLCjetsR05_inclusive
 set BitNumber 2
 # --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R07_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR07_inclusive/JER_VLCjetsR07_inclusive
 set BitNumber 0
 # --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
 }
module BTagging BTagging_WP70_R07_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR07_inclusive/JER_VLCjetsR07_inclusive
 set BitNumber 1
 # --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R07_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR07_inclusive/JER_VLCjetsR07_inclusive
 set BitNumber 2
 # --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R10_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR10_inclusive/JER_VLCjetsR10_inclusive
 set BitNumber 0
 # --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
 }
module BTagging BTagging_WP70_R10_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR10_inclusive/JER_VLCjetsR10_inclusive
 set BitNumber 1
 # --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R10_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR10_inclusive/JER_VLCjetsR10_inclusive
 set BitNumber 2
 # --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R12_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR12_inclusive/JER_VLCjetsR12_inclusive
 set BitNumber 0
 # --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
 }
module BTagging BTagging_WP70_R12_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR12_inclusive/JER_VLCjetsR12_inclusive
 set BitNumber 1
 # --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R12_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR12_inclusive/JER_VLCjetsR12_inclusive
 set BitNumber 2
 # --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}
module BTagging BTagging_WP50_R15_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR15_inclusive/JER_VLCjetsR15_inclusive
 set BitNumber 0
 # --- inlined from MuonCollider/MuonColliderDet_BTag_50.tcl (Delphes 7e6c201093) ---
    # efficiency formula for b-jets
    add EfficiencyFormula {5} {0.5}

    # default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  6e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  2e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  3e-3 )+ \
		(energy >= 500 )* ( abs(eta) <=0.09                     ) * (  3e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  5e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  2e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-3 )+ \
		(energy < 500 && energy >= 250)* ( abs(eta) <=0.09                     ) * (  1e-3 )+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 3e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 1e-3)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 9e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 8e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-4)+ \
		(energy < 250 && energy >= 100)* ( abs(eta) <=0.09                     ) * ( 7e-4)+ \
		(energy < 100 )* ( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (   2e-3 )+ \
		(energy < 100 )* ( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (   7e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (   5e-4 )+ \
		(energy < 100 )* ( abs(eta) <=1.165 && abs(eta)>0.885  ) * (   4e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.885 && abs(eta)>0.655  ) * (   3e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.455 && abs(eta)>0.27   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (   2e-4 )+ \
		(energy < 100 )* ( abs(eta) <=0.09                     ) * (   3e-4 )}

    # efficiency formula for c-jets (misidentification rate)
    add EfficiencyFormula {4} {
		(energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * (  8e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * (  9e-3)+ \
			(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  1e-2)+ \
			(energy >= 500 )*(abs(eta) <=0.09                     ) * (  1e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (  2e-2)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (  6e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (  5e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (  3e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (  4e-3)+ \
			(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    4e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    1e-3)+ \
			(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * (    1e-3)+ \
			(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * (    3e-2 )+ \
			(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * (    7e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * (    3e-3 )+ \
			(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * (    2e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * (    1e-3 )+ \
			(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * (    9e-4 )+ \
			(energy < 100 )*( abs(eta) <=0.09                     ) * (    7e-4 )}
 }
module BTagging BTagging_WP70_R15_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR15_inclusive/JER_VLCjetsR15_inclusive
 set BitNumber 1
 # --- inlined from MuonCollider/MuonColliderDet_BTag_70.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.7}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {(energy >= 500 )*
    (energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 8e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 9e-3 )+ \
			       (energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
			       (energy >= 500 )*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 6e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-3 )+ \
			       (energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 5e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-3 )+ \
			       (energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-2 )+ \
			       (energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 6e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-3 )+ \
			       (energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-3 )+ \
			       (energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-3 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
    (energy >= 500 )*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy >= 500 )*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 4e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 5e-2 )+ \
	(energy >= 500 )*(abs(eta) <=0.09                     ) * ( 6e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
	(energy < 500 && energy >= 250)*(abs(eta) <=0.09                     ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 2e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 8e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 7e-3 )+ \
	(energy < 250 && energy >= 100)*(abs(eta) <=0.09                     ) * ( 7e-3 )+ \
	(energy < 100 )* (abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 1e-1 )+ \
	(energy < 100 )* (abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 7e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
	(energy < 100 )* (abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
	(energy < 100 )* (abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 9e-3 )+ \
	(energy < 100 )* (abs(eta) <=0.09                     ) * ( 9e-3 )
}
}
module BTagging BTagging_WP90_R15_inclusive {
 set JetInputArray JetMomentumSmearing_VLCR15_inclusive/JER_VLCjetsR15_inclusive
 set BitNumber 2
 # --- inlined from MuonCollider/MuonColliderDet_BTag_90.tcl (Delphes 7e6c201093) ---
# efficiency formula for b-jets
add EfficiencyFormula {5} {0.9}
# default efficiency formula (misidentification rate)
add EfficiencyFormula {0} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 5e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 6e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 7e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 8e-2 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 8e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-2 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 8e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-2 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 1e-2 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 1e-2 )
}

# efficiency formula for c-jets (misidentification rate)
add EfficiencyFormula {4} {
	(energy >= 500 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 8e-1 )+ \
		(energy >= 500 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 3e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 4e-1 )+ \
		(energy >= 500 )*( abs(eta) <=0.09                     ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 6e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 500 && energy >= 250)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 4e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 3e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 250 && energy >= 100)*( abs(eta) <=0.09                     ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.66 && abs(eta) > 2.09  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=2.09 && abs(eta) > 1.53  ) * ( 5e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.53 && abs(eta)> 1.165  ) * ( 4e-1 )+ \
		(energy < 100 )*( abs(eta) <=1.165 && abs(eta)>0.885  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.885 && abs(eta)>0.655  ) * ( 3e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.655 && abs(eta)> 0.455 ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.455 && abs(eta)>0.27   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.27 && abs(eta)> 0.09   ) * ( 2e-1 )+ \
		(energy < 100 )*( abs(eta) <=0.09                     ) * ( 2e-1 )
}
}


#############
# tau-tagging
#############

# --- inlined from MuonCollider/MuonColliderDet_TauTagging.tcl (Delphes 7e6c201093) ---
module TauTagging TauTagging_R02N2 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
    set JetInputArray JetMomentumSmearing_VLCR02N2/JER_VLCjetsR02N2
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
    # add EfficiencyFormula {abs(PDG code)} {efficiency formula as a function of eta and pt}
    # default efficiency formula (misidentification rate)
    add EfficiencyFormula {0} {0.02}
    add EfficiencyFormula {11} {0.001}
    # efficiency formula for tau-jets

    add EfficiencyFormula {15} {
	(pt < 5) * (0.0) +
	(pt >=5) * (0.80)
    }
}

module TauTagging TauTagging_R02N3 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR02N3/JER_VLCjetsR02N3
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R02N4 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR02N4/JER_VLCjetsR02N4
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R02N5 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR02N5/JER_VLCjetsR02N5
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R02N6 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR02N6/JER_VLCjetsR02N6
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }


module TauTagging TauTagging_R05N2 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
    set JetInputArray JetMomentumSmearing_VLCR05N2/JER_VLCjetsR05N2
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
    # add EfficiencyFormula {abs(PDG code)} {efficiency formula as a function of eta and pt}
    # default efficiency formula (misidentification rate)
    add EfficiencyFormula {0} {0.02}
    add EfficiencyFormula {11} {0.001}
    # efficiency formula for tau-jets

    add EfficiencyFormula {15} {
	(pt < 5) * (0.0) +
	(pt >=5) * (0.80)
    }
}

module TauTagging TauTagging_R05N3 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR05N3/JER_VLCjetsR05N3
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R05N4 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR05N4/JER_VLCjetsR05N4
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R05N5 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR05N5/JER_VLCjetsR05N5
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R05N6 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR05N6/JER_VLCjetsR05N6
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R07N2 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR07N2/JER_VLCjetsR07N2
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R07N3 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR07N3/JER_VLCjetsR07N3
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R07N4 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR07N4/JER_VLCjetsR07N4
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R07N5 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR07N5/JER_VLCjetsR07N5
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R07N6 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR07N6/JER_VLCjetsR07N6
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R10N2 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR10N2/JER_VLCjetsR10N2
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R10N3 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR10N3/JER_VLCjetsR10N3
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R10N4 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR10N4/JER_VLCjetsR10N4
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R10N5 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR10N5/JER_VLCjetsR10N5
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R10N6 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR10N6/JER_VLCjetsR10N6
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R12N2 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR12N2/JER_VLCjetsR12N2
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R12N3 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR12N3/JER_VLCjetsR12N3
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R12N4 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR12N4/JER_VLCjetsR12N4
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R12N5 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR12N5/JER_VLCjetsR12N5
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R12N6 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR12N6/JER_VLCjetsR12N6
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R15N2 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR15N2/JER_VLCjetsR15N2
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R15N3 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR15N3/JER_VLCjetsR15N3
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R15N4 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR15N4/JER_VLCjetsR15N4
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R15N5 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR15N5/JER_VLCjetsR15N5
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

module TauTagging TauTagging_R15N6 {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR15N6/JER_VLCjetsR15N6
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }


 module TauTagging TauTagging_R02_inclusive {
  set ParticleInputArray Delphes/allParticles
  set PartonInputArray Delphes/partons
  set JetInputArray JetMomentumSmearing_VLCR02_inclusive/JER_VLCjetsR02_inclusive
  set DeltaR 0.5
  set TauPTMin 1.0
  set TauEtaMax 2.5
  add EfficiencyFormula {0} {0.02}
  add EfficiencyFormula {11} {0.001}
  add EfficiencyFormula {15} {
  (pt < 10) * (0.0) +
  (pt >=10) * (0.80)
  }
  }

  module TauTagging TauTagging_R05_inclusive {
   set ParticleInputArray Delphes/allParticles
   set PartonInputArray Delphes/partons
   set JetInputArray JetMomentumSmearing_VLCR05_inclusive/JER_VLCjetsR05_inclusive
   set DeltaR 0.5
   set TauPTMin 1.0
   set TauEtaMax 2.5
   add EfficiencyFormula {0} {0.02}
   add EfficiencyFormula {11} {0.001}
   add EfficiencyFormula {15} {
   (pt < 10) * (0.0) +
   (pt >=10) * (0.80)
   }
   }


module TauTagging TauTagging_R07_inclusive {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR07_inclusive/JER_VLCjetsR07_inclusive
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }


module TauTagging TauTagging_R10_inclusive {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR10_inclusive/JER_VLCjetsR10_inclusive
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }


module TauTagging TauTagging_R12_inclusive {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR12_inclusive/JER_VLCjetsR12_inclusive
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }


module TauTagging TauTagging_R15_inclusive {
 set ParticleInputArray Delphes/allParticles
 set PartonInputArray Delphes/partons
 set JetInputArray JetMomentumSmearing_VLCR15_inclusive/JER_VLCjetsR15_inclusive
 set DeltaR 0.5
 set TauPTMin 1.0
 set TauEtaMax 2.5
 add EfficiencyFormula {0} {0.02}
 add EfficiencyFormula {11} {0.001}
 add EfficiencyFormula {15} {
 (pt < 10) * (0.0) +
 (pt >=10) * (0.80)
 }
 }

##################
# ROOT tree writer
##################

module TreeWriter TreeWriter {
    # add Branch InputArray BranchName BranchClass
    add Branch Delphes/allParticles Particle GenParticle

    add Branch GenJetFinder/jets GenJet Jet

    add Branch FastJetFinderKt/KTjets KTjet Jet

    add Branch JetMomentumSmearing_VLCR05N2/JER_VLCjetsR05N2 VLCjetR05N2 Jet
    add Branch JetMomentumSmearing_VLCR05N3/JER_VLCjetsR05N3 VLCjetR05N3 Jet
    add Branch JetMomentumSmearing_VLCR05N4/JER_VLCjetsR05N4 VLCjetR05N4 Jet
    add Branch JetMomentumSmearing_VLCR05N5/JER_VLCjetsR05N5 VLCjetR05N5 Jet
    add Branch JetMomentumSmearing_VLCR05N6/JER_VLCjetsR05N6 VLCjetR05N6 Jet

    add Branch JetMomentumSmearing_VLCR07N2/JER_VLCjetsR07N2 VLCjetR07N2 Jet
    add Branch JetMomentumSmearing_VLCR07N3/JER_VLCjetsR07N3 VLCjetR07N3 Jet
    add Branch JetMomentumSmearing_VLCR07N4/JER_VLCjetsR07N4 VLCjetR07N4 Jet
    add Branch JetMomentumSmearing_VLCR07N5/JER_VLCjetsR07N5 VLCjetR07N5 Jet
    add Branch JetMomentumSmearing_VLCR07N6/JER_VLCjetsR07N6 VLCjetR07N6 Jet

    add Branch JetMomentumSmearing_VLCR10N2/JER_VLCjetsR10N2 VLCjetR10N2 Jet
    add Branch JetMomentumSmearing_VLCR10N3/JER_VLCjetsR10N3 VLCjetR10N3 Jet
    add Branch JetMomentumSmearing_VLCR10N4/JER_VLCjetsR10N4 VLCjetR10N4 Jet
    add Branch JetMomentumSmearing_VLCR10N5/JER_VLCjetsR10N5 VLCjetR10N5 Jet
    add Branch JetMomentumSmearing_VLCR10N6/JER_VLCjetsR10N6 VLCjetR10N6 Jet

    add Branch JetMomentumSmearing_VLCR12N2/JER_VLCjetsR12N2 VLCjetR12N2 Jet
    add Branch JetMomentumSmearing_VLCR12N3/JER_VLCjetsR12N3 VLCjetR12N3 Jet
    add Branch JetMomentumSmearing_VLCR12N4/JER_VLCjetsR12N4 VLCjetR12N4 Jet
    add Branch JetMomentumSmearing_VLCR12N5/JER_VLCjetsR12N5 VLCjetR12N5 Jet
    add Branch JetMomentumSmearing_VLCR12N6/JER_VLCjetsR12N6 VLCjetR12N6 Jet

    add Branch JetMomentumSmearing_VLCR15N2/JER_VLCjetsR15N2 VLCjetR15N2 Jet
    add Branch JetMomentumSmearing_VLCR15N3/JER_VLCjetsR15N3 VLCjetR15N3 Jet
    add Branch JetMomentumSmearing_VLCR15N4/JER_VLCjetsR15N4 VLCjetR15N4 Jet
    add Branch JetMomentumSmearing_VLCR15N5/JER_VLCjetsR15N5 VLCjetR15N5 Jet
    add Branch JetMomentumSmearing_VLCR15N6/JER_VLCjetsR15N6 VLCjetR15N6 Jet

    add Branch JetMomentumSmearing_VLCR02_inclusive/JER_VLCjetsR02_inclusive VLCjetR02_inclusive Jet
    add Branch JetMomentumSmearing_VLCR05_inclusive/JER_VLCjetsR05_inclusive VLCjetR05_inclusive Jet
    add Branch JetMomentumSmearing_VLCR07_inclusive/JER_VLCjetsR07_inclusive VLCjetR07_inclusive Jet
    add Branch JetMomentumSmearing_VLCR10_inclusive/JER_VLCjetsR10_inclusive VLCjetR10_inclusive Jet
    add Branch JetMomentumSmearing_VLCR12_inclusive/JER_VLCjetsR12_inclusive VLCjetR12_inclusive Jet
    add Branch JetMomentumSmearing_VLCR15_inclusive/JER_VLCjetsR15_inclusive VLCjetR15_inclusive Jet


    ####

    add Branch GenMissingET/momentum GenMissingET MissingET

    add Branch TrackMerger/tracks Track Track
    add Branch Calorimeter/towers Tower Tower

    add Branch HCal/eflowTracks EFlowTrack Track
    add Branch ECal/eflowPhotons EFlowPhoton Tower
    add Branch HCal/eflowNeutralHadrons EFlowNeutralHadron Tower

    add Branch UniqueObjectFinder/photons Photon Photon
    add Branch UniqueObjectFinder/electrons Electron Electron
    add Branch UniqueObjectFinder/muons Muon Muon
    add Branch ForwardMuonMomentumSmearing/muons ForwardMuon Muon

    add Branch MissingET/momentum MissingET MissingET
    add Branch ScalarHT/energy ScalarHT ScalarHT
}
