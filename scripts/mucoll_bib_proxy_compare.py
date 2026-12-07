#!/usr/bin/env python3
"""Compare muon collider runs with and without the BIB track-loss proxy (designs/maia_bib_proxy.txt).

Reads result.json of every run of the MAIA baseline material and resolution at the given radii,
with and without the proxy, from $DETOPT_RUNS, and prints:
- each run's sigma(mu_cc) and sigma(mu_bb), with the bootstrap MC-statistics error;
- the cost of the proxy at each radius, paired by seed (proxy minus no proxy, same seed);
- the 26 mm minus 40 mm difference, paired by seed, with and without the proxy.

Paired differences share the generator events and, by construction of the proxy, the smearing
of every kept track; the tagger is retrained in every run, so they still carry its noise.
The +- on a mean over seeds is the standard error over the seeds (sd / sqrt(n)).

    python3 scripts/mucoll_bib_proxy_compare.py [OUT_JSON]
"""

from __future__ import annotations

import json
import math
import os
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO))

from detopt.design import Design  # noqa: E402
from detopt.evaluate import run_name  # noqa: E402

RUNS = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))
MATERIAL, RESOLUTION = 0.2127, 5.0
RADII = (26.0, 30.0, 40.0)
PROXIES = ("", "powerlaw", "flux")
SEEDS = (1, 2, 3, 4)
QUANTITIES = ("sigma_mu_hcc", "sigma_mu_hbb")


def load(radius: float, proxy: str, seed: int) -> dict | None:
    d = Design(radius, MATERIAL, RESOLUTION, collider="muon-collider", bib_proxy=proxy)
    path = RUNS / run_name(d, seed, 100_000) / "result.json"
    return json.loads(path.read_text()) if path.exists() else None


def mean_se(values: list[float]) -> tuple[float, float]:
    n = len(values)
    m = sum(values) / n
    if n < 2:
        return m, float("nan")
    sd = math.sqrt(sum((v - m) ** 2 for v in values) / (n - 1))
    return m, sd / math.sqrt(n)


def main() -> None:
    runs = {(r, p, s): load(r, p, s) for r in RADII for p in PROXIES for s in SEEDS}
    runs = {k: v for k, v in runs.items() if v is not None}
    out: dict = {"runs": [], "proxy_cost": [], "radius_26_minus_40": []}

    print("radius proxy     seed  sigma(mu_cc) [%]       sigma(mu_bb) [%]")
    for (r, p, s), res in sorted(runs.items()):
        cc, bb = 100 * res["sigma_mu_hcc"], 100 * res["sigma_mu_hbb"]
        ecc, ebb = 100 * res.get("sigma_mu_hcc_mcstat", 0), 100 * res.get("sigma_mu_hbb_mcstat", 0)
        print(f"{r:5.1f}  {p or 'none':9s} {s}     {cc:.4f} +- {ecc:.4f}    {bb:.5f} +- {ebb:.5f}")
        out["runs"].append({"radius_mm": r, "proxy": p, "seed": s, "sigma_mu_hcc": res["sigma_mu_hcc"],
                            "sigma_mu_hbb": res["sigma_mu_hbb"], "run_name": res.get("run_name")})

    print("\nCost of the proxy, paired by seed: (proxy - none) / none, in % of sigma")
    for r in RADII:
        for p in PROXIES[1:]:
            seeds = [s for s in SEEDS if (r, p, s) in runs and (r, "", s) in runs]
            if not seeds:
                continue
            row = {"radius_mm": r, "proxy": p, "seeds": seeds}
            text = []
            for q in QUANTITIES:
                rel = [100 * (runs[r, p, s][q] / runs[r, "", s][q] - 1) for s in seeds]
                m, se = mean_se(rel)
                row[q] = {"mean_pct": m, "se_pct": se, "per_seed_pct": rel}
                text.append(f"{q[-2:]} {m:+.2f} +- {se:.2f} %")
            print(f"  {r:4.1f} mm {p:9s} seeds {seeds}: " + ",  ".join(text))
            out["proxy_cost"].append(row)

    print("\n26 mm vs 40 mm, paired by seed: (sigma(26) - sigma(40)) / sigma(40), in %")
    # The flux model is not run at 40 mm, where it keeps nearly the same tracks as the power
    # law (barrel 98.3 vs 98.1 %, endcap 89.2 vs 87.7 %): its 26 mm runs are compared with the
    # power-law runs at 40 mm.
    for p in PROXIES:
        p40 = "powerlaw" if p == "flux" else p
        seeds = [s for s in SEEDS if (26.0, p, s) in runs and (40.0, p40, s) in runs]
        if not seeds:
            continue
        row = {"proxy": p, "proxy_at_40mm": p40, "seeds": seeds}
        text = []
        for q in QUANTITIES:
            rel = [100 * (runs[26.0, p, s][q] / runs[40.0, p40, s][q] - 1) for s in seeds]
            m, se = mean_se(rel)
            row[q] = {"mean_pct": m, "se_pct": se, "per_seed_pct": rel}
            text.append(f"{q[-2:]} {m:+.2f} +- {se:.2f} %")
        label = (p or "none") + (" (40 mm: powerlaw)" if p40 != p else "")
        print(f"  {label:28s} seeds {seeds}: " + ",  ".join(text))
        out["radius_26_minus_40"].append(row)

    if len(sys.argv) > 1:
        Path(sys.argv[1]).parent.mkdir(parents=True, exist_ok=True)
        Path(sys.argv[1]).write_text(json.dumps(out, indent=1))
        print(f"\nwrote {sys.argv[1]}")


if __name__ == "__main__":
    main()
