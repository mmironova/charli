// See DetoptCRN.h.

#include "DetoptCRN.h"

#include "ExRootAnalysis/ExRootConfReader.h"

#include "TObjArray.h"
#include "TRandom.h"

#include <stdexcept>

namespace detopt
{
static ULong64_t SplitMix64(ULong64_t x)
{
  x += 0x9E3779B97F4A7C15ULL;
  x = (x ^ (x >> 30)) * 0xBF58476D1CE4E5B9ULL;
  x = (x ^ (x >> 27)) * 0x94D049BB133111EBULL;
  return x ^ (x >> 31);
}

ULong_t MixSeed(Long64_t seed, Long64_t event, Long64_t index)
{
  ULong64_t h = SplitMix64(static_cast<ULong64_t>(seed));
  h = SplitMix64(h ^ static_cast<ULong64_t>(event));
  h = SplitMix64(h ^ static_cast<ULong64_t>(index));
  ULong_t s = static_cast<ULong_t>(h & 0xFFFFFFFFULL);
  return s ? s : 1;
}
} // namespace detopt

static Long64_t GlobalInt(ExRootConfReader *conf, const char *name)
{
  Long64_t v = conf->GetInt(name, -1);
  if(v < 0) throw std::runtime_error(std::string("detopt CRN modules need the global card parameter ") + (name + 2));
  return v;
}

// Tags of the reseeds (any distinct numbers; tracks use their index 0, 1, 2, ...).
static const Long64_t kAfterTracks = -2;

void DetoptReseed::Init()
{
  fSeed = GlobalInt(GetConfReader(), "::DetoptSeed");
  fEvent = GlobalInt(GetConfReader(), "::DetoptFirstEvent");
  fTag = GetInt("Tag", -1);
}

void DetoptReseed::Process()
{
  gRandom->SetSeed(detopt::MixSeed(fSeed, fEvent++, fTag));
}

void TrackCovarianceCRN::Init()
{
  fSeed = GlobalInt(GetConfReader(), "::DetoptSeed");
  fEvent = GlobalInt(GetConfReader(), "::DetoptFirstEvent");
  // The one-track array must exist before TrackCovariance::Init imports it
  // (card: set InputArray <this module>/onetrack).
  fOneTrack = ExportArray("onetrack");
  fAllTracks = ImportArray(GetString("CRNInputArray", "TrackMergerPre/tracks"));
  fItAllTracks = fAllTracks->MakeIterator();
  TrackCovariance::Init();
}

void TrackCovarianceCRN::Process()
{
  const Long64_t event = fEvent++;
  Long64_t k = 0;
  TObject *track;
  fItAllTracks->Reset();
  while((track = fItAllTracks->Next()))
  {
    fOneTrack->Clear();
    fOneTrack->Add(track);
    gRandom->SetSeed(detopt::MixSeed(fSeed, event, k++));
    TrackCovariance::Process(); // appends to this module's output array
  }
  fOneTrack->Clear();
  gRandom->SetSeed(detopt::MixSeed(fSeed, event, kAfterTracks));
}

void TrackCovarianceCRN::Finish()
{
  delete fItAllTracks;
  fItAllTracks = nullptr;
  TrackCovariance::Finish();
}
