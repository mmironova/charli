#!/bin/bash
# Build the detopt Delphes plugin (common random numbers, see DetoptCRN.h) against the
# Delphes of the pinned Key4hep release. Run inside the container:
#   ./run.sh bash delphes/build.sh
# Output: $DETOPT_DELPHES_PLUGIN (a directory outside the repo) with libDetoptDelphes.so,
# its dictionary files, and sources.md5 (detopt/simulate.py refuses a stale build).
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
out="${DETOPT_DELPHES_PLUGIN:?source setup.sh first}"
: "${DELPHES_DIR:?Delphes not found: run inside the Key4hep container (./run.sh)}"
mkdir -p "$out"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

inc=(-I"$here" -I"$DELPHES_DIR/include" -I"$DELPHES_DIR/include/TrackCovariance")
cd "$tmp"
cp "$here/DetoptCRN.h" "$here/LinkDef.h" .
rootcling -f DetoptCRNDict.cxx -s "$out/libDetoptDelphes.so" -rml libDetoptDelphes.so \
  -rmf "$out/libDetoptDelphes.rootmap" "${inc[@]}" DetoptCRN.h LinkDef.h
g++ -O2 -fPIC -shared $(root-config --cflags) "${inc[@]}" \
  "$here/DetoptCRN.cc" DetoptCRNDict.cxx \
  -o "$out/libDetoptDelphes.so" \
  -L"$DELPHES_DIR/lib" -lDelphes $(root-config --libs) -Wl,-rpath,"$DELPHES_DIR/lib"
cp DetoptCRNDict_rdict.pcm "$out/" 2>/dev/null || true
(cd "$here" && md5sum DetoptCRN.h DetoptCRN.cc LinkDef.h) > "$out/sources.md5"
echo "built $out/libDetoptDelphes.so"
