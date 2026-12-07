"""The one command: design parameters in, physics number out.

    python -m detopt.evaluate --inner-radius-mm 13.7 \
        --material-x0-percent 0.3 --hit-resolution-um 3

Designs outside design.BOUNDS but inside design.EXTENDED_BOUNDS only run with
--beyond-baseline; their result.json has "beyond_baseline": true.
"""

from __future__ import annotations

import argparse
import json
import os
import resource
import time
from pathlib import Path

from . import analysis, fit, simulate, tagger
from .design import Design, render_card

REPO = Path(__file__).resolve().parent.parent
DEFAULT_TEMPLATE = REPO / "cards" / "idea_template.tcl"


def runs_root() -> Path:
    return Path(os.environ.get("DETOPT_RUNS", REPO / "runs"))


class _Clock:
    """Wall time and CPU time (this process and its finished subprocesses) per stage.
    Stages that come from cache cost almost nothing, so the cost of a design point is
    only complete for a run from scratch."""

    def __init__(self):
        self.stages = {}

    @staticmethod
    def _cpu() -> float:
        s, c = resource.getrusage(resource.RUSAGE_SELF), resource.getrusage(resource.RUSAGE_CHILDREN)
        return s.ru_utime + s.ru_stime + c.ru_utime + c.ru_stime

    def __call__(self, name, fn, *args):
        wall, cpu = time.monotonic(), self._cpu()
        out = fn(*args)
        self.stages[name] = {"wall_s": round(time.monotonic() - wall, 1), "cpu_s": round(self._cpu() - cpu, 1)}
        return out

    def summary(self) -> dict:
        return {
            "stages": self.stages,
            "wall_hours": round(sum(s["wall_s"] for s in self.stages.values()) / 3600, 3),
            "cpu_hours": round(sum(s["cpu_s"] for s in self.stages.values()) / 3600, 2),
            "gpu_hours": 0.0,
            "workers": simulate.default_workers(),
        }


DEFAULT_N_EVENTS = 100000  # per sample; the event count of the design scan


def run_name(design: Design, seed: int = 1, n_events: int = DEFAULT_N_EVENTS) -> str:
    """Run directory name: design.run_name, plus _n<events> for an event count other than
    DEFAULT_N_EVENTS (so runs of different size never overwrite each other), plus _seed<N>
    for seeds other than 1 (the seed of every design point; other seeds are repeats that
    measure the noise)."""
    name = design.run_name
    if n_events != DEFAULT_N_EVENTS:
        name += f"_n{n_events // 1000}k" if n_events % 1000 == 0 else f"_n{n_events}"
    return name if seed == 1 else f"{name}_seed{seed}"


def is_current(result: dict, n_events: int, seed: int) -> bool:
    """A stored result.json matches this code: events, seed, simulation, analysis, tagger."""
    return (result.get("n_events") == n_events and result.get("seed") == seed
            and result.get("simulation_version") == simulate.SIMULATION_VERSION
            and result.get("analysis_version") == analysis.SELECTION_VERSION
            and result.get("tagger") == tagger.description())


def evaluate(
    design: Design,
    n_events: int = 100,
    seed: int = 1,
    template: Path | None = None,
    root: Path | None = None,
    beyond_baseline: bool = False,
) -> dict:
    """Run the full chain for one design, or return the cached result.

    A design outside design.BOUNDS is refused unless beyond_baseline is True.
    template=None uses the collider's template (FCC-ee: DEFAULT_TEMPLATE, the IDEA card;
    muon collider: cards/maia_template.tcl). The analysis follows the collider: FCC-ee ZH
    (H -> cc), or the 10 TeV muon collider WW-fusion H -> bb, cc (analysis.CONFIGS).
    """
    design.check_allowed(beyond_baseline)
    if template is None:
        template = DEFAULT_TEMPLATE if design.collider == "fcc-ee" else design.config.template
    run_dir = (root or runs_root()) / run_name(design, seed, n_events)
    result_file = run_dir / "result.json"

    if result_file.exists():
        cached = json.loads(result_file.read_text())
        if is_current(cached, n_events, seed):
            return cached

    run_dir.mkdir(parents=True, exist_ok=True)
    (run_dir / "design.json").write_text(json.dumps(design.to_dict(), indent=2))

    card = render_card(design, template, run_dir / "card.tcl")
    clock = _Clock()
    sim_args = (card, run_dir, n_events, seed)
    if design.collider != "fcc-ee":
        sim_args += (None, None, None, design.collider)  # sample_names, workers, gen_dir, collider
    sim_files = clock("simulate", simulate.simulate, *sim_args)
    ntuples = clock("ntuples", analysis.make_ntuples, sim_files, run_dir)
    clock("tagger", tagger.train_and_apply, ntuples, run_dir, seed)
    histograms = clock("histograms", analysis.make_histograms, run_dir)
    numbers = clock("fit", fit.expected_uncertainty, histograms)

    result = {
        "design": design.to_dict(),
        "hash": design.hash,
        "run_name": run_name(design, seed, n_events),
        "beyond_baseline": design.beyond_baseline,
        "simulation_version": simulate.SIMULATION_VERSION,
        "analysis_version": analysis.SELECTION_VERSION,
        "tagger": tagger.description(),
        "n_events": n_events,
        "seed": seed,
        **numbers,
        "cost": clock.summary(),
    }
    result_file.write_text(json.dumps(result, indent=2))
    return result


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--inner-radius-mm", type=float, required=True)
    parser.add_argument("--material-x0-percent", type=float, required=True)
    parser.add_argument("--hit-resolution-um", type=float, required=True)
    parser.add_argument("--n-events", type=int, default=100)
    parser.add_argument("--collider", default="fcc-ee", choices=("fcc-ee", "muon-collider"))
    parser.add_argument("--seed", type=int, default=1)
    parser.add_argument("--bib-proxy", default="", choices=("", "powerlaw", "flux"),
                        help="muon collider only: beam-induced background track-loss proxy "
                             "(detopt/colliders/muon_collider.py)")
    parser.add_argument(
        "--beyond-baseline",
        action="store_true",
        help="allow parameters outside design.BOUNDS (up to design.EXTENDED_BOUNDS)",
    )
    args = parser.parse_args()

    design = Design(
        inner_radius_mm=args.inner_radius_mm,
        material_x0_percent=args.material_x0_percent,
        hit_resolution_um=args.hit_resolution_um,
        collider=args.collider,
        bib_proxy=args.bib_proxy,
    )
    result = evaluate(
        design, args.n_events, args.seed, beyond_baseline=args.beyond_baseline
    )
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
