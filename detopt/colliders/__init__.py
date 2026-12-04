"""Collider configurations: which detector card a design is rendered into, and its bounds.

A design point (detopt.design.Design) is always the same three parameters of the
innermost barrel vertex layer; the collider decides what they are applied to:

=================  ==============================  =================================
``Design.collider``  Detector, card template         Config module
=================  ==============================  =================================
``fcc-ee``         IDEA, cards/idea_template.tcl   detopt/colliders/fcc_ee.py
``muon-collider``  MAIA, cards/maia_template.tcl   detopt/colliders/muon_collider.py
=================  ==============================  =================================

Each config module defines BASELINE (the detector's own values, in design units),
BOUNDS and EXTENDED_BOUNDS (with their sources), SILICON_X0_M (the radiation length the
template keeps fixed, used to convert % X0 into a thickness) and TEMPLATE.
"""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path

from . import fcc_ee, muon_collider

PARAMS = ("inner_radius_mm", "material_x0_percent", "hit_resolution_um")
DEFAULT = "fcc-ee"


@dataclass(frozen=True)
class Collider:
    name: str
    detector: str
    template: Path
    baseline: dict[str, float]
    bounds: dict[str, tuple[float, float]]
    extended_bounds: dict[str, tuple[float, float]]
    silicon_x0_m: float
    # Prefix of run directory names; empty for FCC-ee, so its existing runs keep their names.
    run_prefix: str


def _from_module(module) -> Collider:
    return Collider(
        name=module.NAME,
        detector=module.DETECTOR,
        template=module.TEMPLATE,
        baseline=dict(module.BASELINE),
        bounds=dict(module.BOUNDS),
        extended_bounds=dict(module.EXTENDED_BOUNDS),
        silicon_x0_m=module.SILICON_X0_M,
        run_prefix=module.RUN_PREFIX,
    )


COLLIDERS = {c.name: c for c in (_from_module(fcc_ee), _from_module(muon_collider))}


def get(name: str) -> Collider:
    try:
        return COLLIDERS[name]
    except KeyError:
        raise ValueError(f"unknown collider {name!r}; known: {', '.join(COLLIDERS)}") from None
