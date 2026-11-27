#!/usr/bin/env python3
"""1D scans of each design parameter around the baseline, plus baseline repeats with
other seeds to measure the noise.

    source /cvmfs/sft.cern.ch/lcg/views/LCG_106/x86_64-el9-gcc13-opt/setup.sh
    PY=/cvmfs/sft.cern.ch/lcg/views/LCG_106/x86_64-el9-gcc13-opt/bin/python3
    $PY scripts/scan.py write              # designs/scan.txt (one line per job)
    $PY scripts/scan.py submit [SBATCH ARGS]  # sbatch the job array (account in the Slurm script)
    $PY scripts/scan.py plot [OUT_DIR]     # read results from $DETOPT_RUNS, plot, summarise

Scan points: 7 per parameter (SCAN), the other two parameters at the baseline. The
baseline is one design shared by the three scans, so there are 19 distinct designs.
Noise: the baseline with seeds 2..6 (REPEAT_SEEDS) besides seed 1. A seed sets the
Delphes smearing and the tagger initialisation; the generator events are the same for
every design and seed, so the seed spread is the noise that does not cancel between
design points. Every point gets that spread (sample standard deviation of the six
baseline values) as its error bar.
"""

import json
import os
import subprocess
import sys
from pathlib import Path

import numpy as np

REPO = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO))

from detopt.design import BASELINE, BOUNDS, Design  # noqa: E402

DESIGNS_FILE = REPO / "designs" / "scan.txt"
B = BASELINE
# Equal steps on each side of the baseline, to the edges of design.BOUNDS. The baseline
# radius (13.7 mm) is the lower edge of BOUNDS, so two radius points go below it, into
# design.EXTENDED_BOUNDS ("beyond baseline", down to CLD's 12.5 mm).
SCAN = {
    "inner_radius_mm": [12.5, 13.1, B.inner_radius_mm, 14.65, 15.6, 16.55, 17.5],
    "material_x0_percent": [0.075, 0.16, 0.245, B.material_x0_percent, 0.44, 0.55, 0.66],
    "hit_resolution_um": [2.0, 2.33, 2.67, B.hit_resolution_um, 4.0, 5.0, 6.0],
}
REPEAT_SEEDS = (2, 3, 4, 5, 6)
TITLE = {
    "inner_radius_mm": "Innermost-layer radius [mm]",
    "material_x0_percent": "Innermost-layer material [% X_{0}]",
    "hit_resolution_um": "Innermost-layer hit resolution [#mum]",
}


def scan_designs() -> list[tuple[Design, int]]:
    """(design, seed) of every job, without duplicates; the baseline (seed 1) comes first."""
    jobs = [(B, 1)]
    for name, values in SCAN.items():
        for v in values:
            d = Design(**{**B.to_dict(), name: v})
            if (d, 1) not in jobs:
                jobs.append((d, 1))
    return jobs + [(B, s) for s in REPEAT_SEEDS]


def write() -> Path:
    lines = []
    for d, seed in scan_designs():
        cols = [repr(float(v)) for v in (d.inner_radius_mm, d.material_x0_percent, d.hit_resolution_um)]
        if seed != 1:
            cols.append(f"seed={seed}")
        if d.beyond_baseline:
            cols.append("beyond-baseline")
        lines.append(" ".join(cols))
    DESIGNS_FILE.write_text("\n".join(lines) + "\n")
    print(f"{DESIGNS_FILE}: {len(lines)} jobs")
    return DESIGNS_FILE


def submit(sbatch_args: list[str]) -> None:
    path = write()
    n = len(path.read_text().splitlines())
    out = subprocess.run(["sbatch", "--parsable", f"--array=1-{n}", *sbatch_args, "slurm/evaluate_array.sh", str(path)],
                         cwd=REPO, check=True, capture_output=True, text=True).stdout.strip()
    print(f"submitted job array {out} ({n} tasks)")


# ----------------------------------------------------------------------------- results
def runs_root() -> Path:
    return Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs"))


def load_results() -> dict:
    from detopt.evaluate import run_name  # noqa: PLC0415

    res = {}
    for d, seed in scan_designs():
        f = runs_root() / run_name(d, seed) / "result.json"
        res[(d, seed)] = json.loads(f.read_text()) if f.exists() else None
    return res


def noise(res: dict) -> tuple[float, list[float]]:
    vals = [r["sigma_mu_hcc"] for (d, s), r in res.items() if d == B and r is not None]
    return (float(np.std(vals, ddof=1)) if len(vals) > 1 else float("nan")), vals


def linear_fit(x, y, err):
    """Weighted straight line y = a + b x; returns (b, sigma_b, chi2, ndf)."""
    w = 1 / np.asarray(err) ** 2
    A = np.vstack([np.ones_like(x), x]).T
    cov = np.linalg.inv(A.T @ (A * w[:, None]))
    a, b = cov @ (A.T @ (w * y))
    chi2 = float(np.sum(w * (y - a - b * x) ** 2))
    return float(b), float(np.sqrt(cov[1, 1])), chi2, len(x) - 2


def summarise(res: dict) -> dict:
    sig, base_vals = noise(res)
    base = float(np.mean(base_vals))
    n_events = next(r["n_events"] for r in res.values() if r is not None)
    out = {"n_events_per_sample": n_events, "baseline_values": base_vals, "baseline_mean": base,
           "noise_sigma": sig, "noise_relative": sig / base, "parameters": {}}
    for name, values in SCAN.items():
        pts = [(v, res[(Design(**{**B.to_dict(), name: v}), 1)]) for v in values]
        pts = [(v, r["sigma_mu_hcc"]) for v, r in pts if r is not None]
        if len(pts) < 3:
            continue
        x, y = np.array([p[0] for p in pts]), np.array([p[1] for p in pts])
        slope, slope_err, chi2, ndf = linear_fit(x, y, np.full(len(y), sig))
        full = slope * (max(values) - min(values))  # change across the scan range (linear fit)
        step = abs(slope) * np.median(np.diff(sorted(values)))  # change between neighbouring points
        # noise scales as 1/sqrt(N): events per sample for a 3 sigma slope, and for a
        # 2 sigma difference between neighbouring points (difference noise = sqrt(2) sigma)
        n_slope = n_events * (3 * slope_err / abs(slope)) ** 2 if slope else float("inf")
        n_step = n_events * (2 * np.sqrt(2) * sig / step) ** 2 if step else float("inf")
        out["parameters"][name] = {
            "values": x.tolist(), "sigma_mu_hcc": y.tolist(),
            "slope_per_unit": slope, "slope_error": slope_err, "slope_significance": abs(slope) / slope_err,
            "change_over_range": full, "change_over_range_in_noise": abs(full) / sig,
            "change_per_step": step, "chi2_linear": chi2, "ndf": ndf,
            "events_for_3sigma_slope": n_slope, "events_for_2sigma_neighbours": n_step,
        }
    return out


# ----------------------------------------------------------------------------- plots
def plot(out_dir: Path) -> None:
    sys.path.insert(0, str(Path.home() / ".claude/skills/physics-plots/scripts"))
    import plotstyle as ps  # noqa: PLC0415

    res = load_results()
    missing = [f"{d.run_name} seed {s}" for (d, s), r in res.items() if r is None]
    if missing:
        print("missing results:", *missing, sep="\n  ")
    summary = summarise(res)
    sig = summary["noise_sigma"]
    out_dir.mkdir(parents=True, exist_ok=True)
    colour = ps.hexcolor("#3f90da")
    for name, p in summary["parameters"].items():
        x, y = np.array(p["values"]), 100 * np.array(p["sigma_mu_hcc"])
        lo, hi = BOUNDS[name]
        span = max(SCAN[name]) - min(SCAN[name])
        ymid, yhalf = 0.5 * (y.min() + y.max()), max(0.5 * (y.max() - y.min()) + 100 * sig, 0.05)
        c = ps.canvas(f"c_{name}")
        fr = ps.frame(min(SCAN[name]) - 0.06 * span, max(SCAN[name]) + 0.06 * span,
                      ymid - 1.4 * yhalf, ymid + 3.0 * yhalf, TITLE[name], "Expected #sigma(#mu_{c#bar{c}}) [%]")
        base_x = getattr(B, name)
        ps.boxes([(fr.GetXaxis().GetXmin(), lo)] if lo > fr.GetXaxis().GetXmin() else [],
                 fr.GetMinimum(), fr.GetMaximum())
        ps.vline(base_x, fr.GetMinimum(), ymid + 1.2 * yhalf, style=3)
        inside = np.array([lo - 1e-9 <= v <= hi + 1e-9 for v in x])
        graphs = []
        for sel, marker in ((inside, 20), (~inside, 24)):
            if sel.any():
                g = ROOT.TGraphErrors(int(sel.sum()), x[sel].astype(float), y[sel].astype(float),
                                      np.zeros(int(sel.sum())), np.full(int(sel.sum()), 100 * sig))
                g.SetMarkerStyle(marker); g.SetMarkerSize(1.2); g.SetMarkerColor(colour); g.SetLineColor(colour)
                g.SetLineWidth(2)
                g.Draw("P SAME")
                ps.keep(g)
                graphs.append((g, marker))
        ps.text(0.20, 0.87, "FCC-ee", size=0.05, font=62)
        ps.text(0.345, 0.87, "Simulation", size=0.05)
        ps.text(0.20, 0.81, ps.fix(f"IDEA, Delphes, #sqrt{{s}} = 240 GeV, {summary['n_events_per_sample'] // 1000}k events per sample"), size=0.04)
        ps.text(0.20, 0.75, ps.fix("Z(#nu#nu)H + Z(ll)H, H #rightarrow c#bar{c}"), size=0.04)
        leg = ps.legend(0.55, 0.62 if len(graphs) > 1 else 0.68, 0.93, 0.74, size=0.035)
        for g, marker in graphs:
            leg.AddEntry(g, "within design bounds" if marker == 20 else "beyond baseline bounds", "pe")
        leg.Draw()
        ps.save(c, f"{out_dir}/scan_{name}")
    (out_dir / "scan_summary.json").write_text(json.dumps(summary, indent=2))
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else "write"
    if cmd == "write":
        write()
    elif cmd == "submit":
        submit(sys.argv[2:])
    elif cmd == "plot":
        import ROOT  # noqa: E402, F401
        plot(Path(sys.argv[2]) if len(sys.argv) > 2 else runs_root() / "_scan")
    else:
        sys.exit(__doc__)
