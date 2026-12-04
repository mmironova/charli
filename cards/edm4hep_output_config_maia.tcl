# EDM4hep output for the MAIA card (cards/maia_template.tcl), following k4SimDelphes 00-07-06's
# edm4hep_output_config.tcl. Collection names are the Delphes TreeWriter branches of the
# muon collider card (EFlowTrack, EFlowPhoton, EFlowNeutralHadron, Particle, Muon, ...);
# no jet collection: detopt clusters
# its own jets from ReconstructedParticles (analysis.py).

module EDM4HepOutput EDM4HepOutput {
    add ReconstructedParticleCollections EFlowTrack EFlowPhoton EFlowNeutralHadron
    add GenParticleCollections           Particle
    add MuonCollections                  Muon
    add ElectronCollections              Electron
    add PhotonCollections                Photon
    add MissingETCollections             MissingET
    add ScalarHTCollections              ScalarHT
    set RecoParticleCollectionName       ReconstructedParticles
    set RecoMCParticleLinkCollectionName  RecoMCLink
}
