#!/bin/bash
# Run a command inside the Muon Collider (MAIA) container: ./run-mucoll.sh <command> [args...]
#
# Separate from run.sh (Key4hep, FCC-ee/IDEA): a different image and software stack.
# Feasibility work only; nothing in detopt/ calls this yet.
#
# Inside, the mucoll stack is set up (/opt/setup_mucoll.sh) and, unless MUCOLL_GEOM is empty,
# mucoll-benchmarks' setup_config.sh exports MUCOLL_GEO, MUCOLL_MATMAP, MUCOLL_CONFIG and
# MUCOLL_CONFIG_NAME for that geometry, as the MAIA guide on the muon collider wiki does.
set -euo pipefail

# mucoll-stack release image (github.com/MuonColliderSoft/mucoll-spack). Pull it with:
#   shifterimg pull $MUCOLL_IMAGE
# 2026-12-02: v3.2 (2026-11-18) is the newest tagged release; v3.3 is being prepared.
# Do not use :latest, it is the rolling build of the main branch. mucoll-sim-alma9 stopped
# at v2.9.8 (2.x, Marlin/LCIO) and is no longer on ghcr.io; ubuntu24 replaced it.
export MUCOLL_IMAGE="${MUCOLL_IMAGE:-ghcr.io/muoncollidersoft/mucoll-sim-ubuntu24:v3.2}"

# Steering files (mucoll-benchmarks, with MAIAConfig as a submodule), cloned outside the repo:
#   git clone --recurse-submodules https://github.com/MuonColliderSoft/mucoll-benchmarks.git
export MUCOLL_BENCHMARKS="${MUCOLL_BENCHMARKS:-/global/cfs/cdirs/atlas/mironova/detector_opt/mucoll/mucoll-benchmarks}"

# Geometry for setup_config.sh: MAIA_v0 is the validated production model in k4geo;
# MAIA_v1 (same geometry, computed field map) is marked "development". Empty: skip.
export MUCOLL_GEOM="${MUCOLL_GEOM-MAIA_v0}"

# Shifter does not run the image's entrypoint (source /opt/setup_mucoll.sh), so do it here.
# The host PYTHONPATH and ~/.local packages must not leak into the container's Python.
# Setup output is kept quiet on success and shown if a step fails.
exec shifter --image="$MUCOLL_IMAGE" /bin/bash -c '
    unset PYTHONPATH PYTHONHOME
    export PYTHONNOUSERSITE=1
    log=$(mktemp)
    if ! source /opt/setup_mucoll.sh >"$log" 2>&1; then
        echo "mucoll setup failed in $MUCOLL_IMAGE:" >&2
        cat "$log" >&2; rm -f "$log"; exit 1
    fi
    if [ -n "$MUCOLL_GEOM" ]; then
        if ! source "$MUCOLL_BENCHMARKS/setup_config.sh" "$MUCOLL_BENCHMARKS" "$MUCOLL_GEOM" >"$log" 2>&1 \
                || [ -z "${MUCOLL_GEO:-}" ]; then
            echo "setup_config.sh failed for $MUCOLL_GEOM ($MUCOLL_BENCHMARKS):" >&2
            cat "$log" >&2; rm -f "$log"; exit 1
        fi
    fi
    rm -f "$log"
    exec "$@"' bash "$@"
