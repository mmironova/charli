"""Plots and the flux-calibrated extrapolation for the BIB SimHit density study.

Reads hit_density.json (mucoll_bib_hit_density.py) and primary_flux.json (mucoll_bib_primary_flux.py)
from $DETOPT_RUNS/mucoll_bib_hit_density/ and makes
  bib_density_vs_radius      barrel layers of VXD and IT, three time selections, power-law fits
  bib_density_vxd_model      VXD barrel, MAIA window: hits split by primary type, power law,
                             and the primary-flux model  D(R) = k_gamma Phi_gamma(R) + k_e Phi_e(R)
                             with k fitted on the existing layers
"""

from __future__ import annotations

import json
import os
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path.home() / ".claude/skills/physics-plots/scripts"))
import plotstyle as ps  # noqa: E402
import ROOT  # noqa: E402

D = Path(os.environ.get("DETOPT_RUNS", "/global/cfs/cdirs/atlas/mironova/detector_opt/outputs")) / "mucoll_bib_hit_density"
SCAN = (26.0, 40.0)


def header(lines, x=0.20, y=0.875, size=0.034):
    ps.text(x, y, "#font[62]{Muon Collider}  #font[42]{Simulation}", size=size * 1.2)
    for i, ln in enumerate(lines):
        ps.text(x, y - (i + 1) * 1.45 * size, ln, size=size)


def graph_err(pts, color, marker, size=1.1):
    g = ROOT.TGraphErrors(len(pts))
    for i, (x, y, e) in enumerate(pts):
        g.SetPoint(i, x, y); g.SetPointError(i, 0, e)
    g.SetMarkerColor(color); g.SetLineColor(color); g.SetMarkerStyle(marker); g.SetMarkerSize(size); g.SetLineWidth(2)
    g.Draw("P SAME")
    return ps.keep(g)


def main():
    ROOT.gROOT.SetBatch(True)
    hd = json.loads((D / "hit_density.json").read_text())
    fl = json.loads((D / "primary_flux.json").read_text())
    rows, fits = hd["layers"], hd["fits_power_law_D30_times_R_over_30mm_to_minus_n"]
    nf = rows[0]["files_sim_mp"]
    common = f"BIB_v9 (MAIA_v0), {nf}+{nf} files, 1667 files per beam = 1 BX, no IPP"
    barrel = [r for r in rows if "Barrel" in r["collection"]]

    # ---------------------------------------------------------- 1: all barrel layers
    c = ps.canvas("c1", logx=True, logy=True)
    fr = ps.frame(20, 800, 5, 5e4, "Radius of barrel layer [mm]", "SimHits / cm^{2} / bunch crossing")
    styles = {"all": (ps.palette(0), 20, "all SimHits"), "overlay": (ps.palette(1), 21, "overlay window"),
              "maia": (ps.palette(2), 33, "MAIA digitiser window")}
    leg = ps.legend(0.56, 0.60, 0.93, 0.76, size=0.032)
    for sel, (col, mk, lab) in styles.items():
        g = graph_err([(r["r_mm"], r[f"density_{sel}"], r[f"density_{sel}_err"]) for r in barrel], col, mk, 1.3 if mk == 33 else 1.1)
        for name, lo, hi in (("vxd_barrel", 30, 103), ("it_barrel", 127, 554)):
            f = fits[f"{name}_{sel}"]
            xs = np.geomspace(lo, hi, 50)
            ps.line(xs, f["D30"] * (xs / 30) ** -f["n"], col, width=1)
        leg.AddEntry(g, lab, "p")
    leg.Draw()
    ps.log_x_labels(fr, [20, 30, 50, 100, 200, 500], 5)
    header([common, "VXD and inner-tracker barrel; lines: power-law fits"])
    ROOT.gPad.RedrawAxis()
    ps.save(c, str(D / "bib_density_vs_radius"))

    # ---------------------------------------------------------- 2: VXD barrel, MAIA window, flux model
    vxd = [r for r in rows if r["collection"] == "VertexBarrelCollection"]
    R = np.array(fl["radii_mm"]); phig = np.array(fl["flux_gamma_maia"]); phie = np.array(fl["flux_e_maia"])
    rl = np.array([r["r_mm"] for r in vxd])
    hg = np.array([r["density_maia"] * r["parent_frac_maia"]["gamma"] for r in vxd])
    he = np.array([r["density_maia"] * r["parent_frac_maia"]["e"] for r in vxd])
    err = np.array([r["density_maia_err"] for r in vxd])
    ig = [int(np.argmin(abs(R - x))) for x in rl]
    # calibration: photon factor on the three innermost layers (30-51 mm), e factor where e-parent hits exist (30, 32 mm)
    kg = hg[:3].sum() / phig[ig][:3].sum()
    ke = he[:2].sum() / phie[ig][:2].sum()
    model = kg * phig + ke * phie
    f = fits["vxd_barrel_maia"]
    pl = f["D30"] * (R / 30) ** -f["n"]
    i30 = int(np.argmin(abs(R - 30.165)))
    res = {"k_gamma_hits_per_crossing": kg, "k_e_hits_per_crossing": ke,
           "radii_mm": R.tolist(), "model_density": model.tolist(), "power_law_density": pl.tolist(),
           "model_ratio_to_30mm": (model / model[i30]).tolist(), "power_law_ratio_to_30mm": (pl / pl[i30]).tolist(),
           "check_existing_layers": [{"r_mm": float(x), "measured": float(r["density_maia"]), "model": float(model[j])}
                                     for x, r, j in zip(rl, vxd, ig)]}
    (D / "extrapolation_model.json").write_text(json.dumps(res, indent=1))

    c = ps.canvas("c2", logx=True, logy=True)
    fr = ps.frame(22, 130, 3, 2e4, "Radius of vertex barrel layer [mm]", "SimHits / cm^{2} / BX in MAIA window")
    box = ROOT.TBox(SCAN[0], 3, SCAN[1], 2e4); box.SetFillColor(ps.tint(9, 0.85)); box.Draw(); ps.keep(box)
    ps.text(26.4, 4.0, "radius scan", size=0.028, color=ROOT.kGray + 2, ndc=False)
    ps.vline(24.0, 3, 2e4, style=3); ps.text(23.0, 4.5, "beam pipe", size=0.026, color=ROOT.kGray + 2, ndc=False, angle=90)
    lm = ps.line(R, model, ROOT.kBlack, width=2)
    lg = ps.line(R, kg * phig, ps.palette(1), style=2, width=1)
    le = ps.line(R[phie > 0], (ke * phie)[phie > 0], ps.palette(0), style=2, width=1)
    xs = np.geomspace(30.165, 102.2, 40); xd = np.geomspace(24.5, 30.165, 10)
    lp = ps.line(xs, f["D30"] * (xs / 30) ** -f["n"], ps.palette(2), width=2)
    ps.line(xd, f["D30"] * (xd / 30) ** -f["n"], ps.palette(2), style=3, width=2)
    gt = graph_err([(x, r["density_maia"], e) for x, r, e in zip(rl, vxd, err)], ROOT.kBlack, 20)
    gg = graph_err([(x, y, 0) for x, y in zip(rl, hg)], ps.palette(1), 24, 1.0)
    ge = graph_err([(x, y, 0) for x, y in zip(rl, he) if y > 0], ps.palette(0), 25, 1.0)
    leg = ps.legend(0.50, 0.50, 0.93, 0.76, size=0.029)
    leg.AddEntry(gt, "SimHits, all primaries", "lep")
    leg.AddEntry(gg, "  from primary #gamma", "p")
    leg.AddEntry(ge, "  from primary e^{#pm}", "p")
    leg.AddEntry(lp, ps.fix(f"power-law fit, n = {f['n']:.2f}"), "l")
    leg.AddEntry(lm, "primary-flux model", "l")
    leg.AddEntry(lg, ps.fix(f"  #gamma flux #times {kg:.3f}"), "l")
    leg.AddEntry(le, ps.fix(f"  e^{{#pm}} flux #times {ke:.2f}"), "l")
    leg.Draw()
    ps.log_x_labels(fr, [30, 40, 50, 70, 100], 3)
    header([common, "VXD barrel, t #minus |x|/c in [#minus0.09, 0.15] ns, 30 ps"])
    ROOT.gPad.RedrawAxis()
    ps.save(c, str(D / "bib_density_vxd_model"))

    print(f"k_gamma = {kg:.4f} hits per crossing photon, k_e = {ke:.2f} hits per crossing e+-")
    for x, r, j in zip(rl, vxd, ig):
        print(f"  layer r={x:6.1f}: measured {r['density_maia']:7.1f} +- {r['density_maia_err']:5.1f}, model {model[j]:7.1f}, power law {pl[j]:7.1f}")
    print(f"{'R':>7s} {'model':>8s} {'power':>8s} {'model/30':>9s} {'power/30':>9s} {'e share':>8s}")
    for j, x in enumerate(R):
        print(f"{x:7.2f} {model[j]:8.1f} {pl[j]:8.1f} {model[j] / model[i30]:9.2f} {pl[j] / pl[i30]:9.2f} {ke * phie[j] / model[j]:8.2f}")


if __name__ == "__main__":
    main()
