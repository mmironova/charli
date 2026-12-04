// Common random numbers across design points for Delphes (detopt).
//
// Delphes draws every random number from one stream (gRandom) per job. The track
// smearing (TrackCovariance -> SolTrack) draws one number per layer a track crosses,
// so a design that changes which layers a track crosses (e.g. the innermost-layer
// radius, with its length fixed) shifts every later draw in the job: two designs with
// the same seed then smear the same events independently.
//
// These modules key the stream on (job seed, absolute event index, track index), so a
// design change can only alter the random numbers of the track it affects:
//   DetoptReseed        reseeds gRandom per event (put first in the ExecutionPath);
//   TrackCovarianceCRN  is Delphes' TrackCovariance, run one track at a time with
//                       gRandom reseeded per track, then reseeded again for the
//                       modules after it. A smeared track whose momentum, impact
//                       parameters or their errors are not finite is dropped (counted,
//                       printed at the end): TrackCovariance returns NaN for rare
//                       displaced tracks in the MAIA geometry, which crashes the jet
//                       clustering. FCC-ee (IDEA) has none.
// Global card parameters (written by detopt/simulate.py):
//   set DetoptSeed <job seed>   set DetoptFirstEvent <index of the job's first event in its input file>

#ifndef DetoptCRN_h
#define DetoptCRN_h

#include "classes/DelphesModule.h"
#include "modules/TrackCovariance.h"

class TIterator;
class TObjArray;

namespace detopt
{
// Seed for TRandom3::SetSeed, never 0 (0 would seed from the clock).
ULong_t MixSeed(Long64_t seed, Long64_t event, Long64_t index);
} // namespace detopt

class DetoptReseed: public DelphesModule
{
public:
  DetoptReseed() = default;
  void Init();
  void Process();
  void Finish() {}

private:
  Long64_t fSeed = 0;
  Long64_t fEvent = 0; // absolute index of the next event in the input file
  Long64_t fTag = 0;

  ClassDef(DetoptReseed, 1)
};

class TrackCovarianceCRN: public TrackCovariance
{
public:
  TrackCovarianceCRN() = default;
  void Init();
  void Process();
  void Finish();

private:
  Long64_t fSeed = 0;
  Long64_t fEvent = 0;

  const TObjArray *fAllTracks = nullptr; //! the real input (CRNInputArray)
  TIterator *fItAllTracks = nullptr; //!
  TObjArray *fOneTrack = nullptr; //! what TrackCovariance reads (its InputArray)
  TObjArray *fOutTracks = nullptr; //! TrackCovariance's output array (OutputArray)
  Long64_t fDroppedNonFinite = 0;

  ClassDef(TrackCovarianceCRN, 1)
};

#endif
