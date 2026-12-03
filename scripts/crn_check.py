#!/usr/bin/env python3
"""Are two runs smeared with the same random numbers (common random numbers)?

    ./run.sh python scripts/crn_check.py REF_RUN OTHER_RUN [OTHER_RUN ...] [--sample S] [--events N]

Runs are names under $DETOPT_SCRATCH_RUNS. For the same generator events, compares the
track curvature (omega) track by track: the drift chamber measures it, so a vertex-detector
change barely moves it when the random numbers are the same (|d omega| < 0.3 sigma), and
moves it by ~1.4 sigma when they are not. Prints the fraction of tracks and of events in
step, per block of events, so a stream that falls out of step part-way shows up.
"""

import argparse
import os

import awkward as ak
import numpy as np
import uproot

B = "_EFlowTrack_trackStates/_EFlowTrack_trackStates."


def load(run: str, sample: str, n: int):
    f = f"{os.environ['DETOPT_SCRATCH_RUNS']}/{run}/sim/{sample}/part_000.edm4hep.root"
    a = uproot.open(f)["events"].arrays([B + "omega", B + "covMatrix.values[21]"], entry_stop=n)
    return a[B + "omega"], np.sqrt(np.abs(a[B + "covMatrix.values[21]"][:, :, 5]))


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("ref")
    ap.add_argument("others", nargs="+")
    ap.add_argument("--sample", default="wzp6_ee_nunuH_Hcc_ecm240")
    ap.add_argument("--events", type=int, default=2000)
    args = ap.parse_args()
    om_a, sig_a = load(args.ref, args.sample, args.events)
    for run in args.others:
        om_b, _ = load(run, args.sample, args.events)
        same_n = (ak.num(om_a) == ak.num(om_b)).to_numpy()
        idx = np.where(same_n)[0]
        pull = np.abs(om_a[idx] - om_b[idx]) / sig_a[idx]
        tracks = float(np.mean(ak.flatten(pull).to_numpy() < 0.3))
        step = np.zeros(len(same_n), bool)
        step[idx] = ak.all(pull < 0.3, axis=1).to_numpy()
        blocks = " ".join(f"{step[i:i + 250].mean():.0%}" for i in range(0, len(step), 250))
        print(f"{run}: tracks in step {tracks:.1%}; events with every track in step {step.mean():.1%} "
              f"(per 250 events: {blocks}); track count differs in {np.mean(~same_n):.1%} of events")


if __name__ == "__main__":
    main()
