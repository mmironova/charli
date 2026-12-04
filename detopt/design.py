"""A detector design point and its rendering into a Delphes card.

The three parameters describe the innermost barrel layer of a vertex detector. Which
detector, card template, baseline and bounds they belong to is set by the collider
configuration (``Design.collider``, see detopt/colliders/):

- ``fcc-ee`` (default): IDEA, the first ``VTXLOW`` line of the ``TrackCovariance``
  geometry in ``cards/idea_template.tcl``; bounds and sources in colliders/fcc_ee.py.
- ``muon-collider``: MAIA, the innermost (double) vertex barrel layer of
  ``cards/maia_template.tcl``; bounds and sources in colliders/muon_collider.py.

The module-level BOUNDS, EXTENDED_BOUNDS, BASELINE and SILICON_X0_M are the FCC-ee ones,
as before the collider configurations existed.

Units and conversions (done here, not in the card)
--------------------------------------------------
The card's geometry table is in SI units. ``card_values`` converts:

==========================  ===============================  ===========================
Design field                Card column                      Conversion
==========================  ===============================  ===========================
``inner_radius_mm``         ``r`` (m)                        ``r_m = r_mm / 1e3``
``material_x0_percent``     ``w``, layer thickness (m)       ``w_m = (pct / 100) * X0_Si``
``hit_resolution_um``       ``reso_up`` and ``reso_down`` (m)  ``sigma_m = sigma_um / 1e6``
==========================  ===============================  ===========================

Material: the card describes a layer by a thickness ``w`` and a radiation
length ``X0``. TrackCovariance uses them only as the ratio ``w / X0`` (multiple
scattering), so the template keeps ``X0`` fixed at the collider's ``silicon_x0_m``
(0.0937 m for both) and the design sets ``w``. A percentage of X0 is therefore a
silicon-equivalent thickness: 0.1 % X0 = 93.7 um of silicon.

Resolution: the same value is written to both measurement sides of the layer.

Numbers are written with ``CARD_FORMAT`` (9 significant digits, ``%g`` style).
This reproduces the stock IDEA card's own spelling ("0.0137", "0.000309", "3e-06"),
so rendering the FCC-ee ``BASELINE`` gives back the stock card byte for byte.

Identity: an FCC-ee design's hash and run name are those of its three parameters only
(unchanged, so existing runs stay valid); other colliders add their name to the hash
and a prefix to the run name, so equal numbers on two colliders never share a run.
"""

from __future__ import annotations

import hashlib
import json
from dataclasses import dataclass, field
from pathlib import Path

from . import colliders
from .colliders import PARAMS, Collider

CARD_FORMAT = "{:.9g}"

_FCC = colliders.get("fcc-ee")
SILICON_X0_M = _FCC.silicon_x0_m
BOUNDS = _FCC.bounds
EXTENDED_BOUNDS = _FCC.extended_bounds


def _within(design: Design, bounds: dict[str, tuple[float, float]]) -> list[str]:
    """Names and values of the parameters outside the given bounds."""
    outside = []
    for name, (low, high) in bounds.items():
        value = getattr(design, name)
        if not low <= value <= high:
            outside.append(f"{name}={value} is outside [{low}, {high}]")
    return outside


@dataclass(frozen=True)
class Design:
    """A design point: three parameters of the innermost vertex layer, on one collider."""

    inner_radius_mm: float
    material_x0_percent: float
    hit_resolution_um: float
    collider: str = field(default=colliders.DEFAULT)

    def __post_init__(self) -> None:
        config = colliders.get(self.collider)  # raises for an unknown collider
        outside = _within(self, config.extended_bounds)
        if outside:
            raise ValueError(f"{self.collider}: " + "; ".join(outside))

    @property
    def config(self) -> Collider:
        return colliders.get(self.collider)

    @property
    def beyond_baseline(self) -> bool:
        """True if any parameter is outside the collider's BOUNDS (but inside EXTENDED_BOUNDS)."""
        return bool(_within(self, self.config.bounds))

    def check_allowed(self, beyond_baseline: bool = False) -> None:
        """Raise unless the design is within BOUNDS, or beyond_baseline is allowed."""
        outside = _within(self, self.config.bounds)
        if outside and not beyond_baseline:
            raise ValueError(
                "; ".join(outside)
                + " (beyond baseline: pass --beyond-baseline to run it anyway)"
            )

    def parameters(self) -> dict[str, float]:
        """The three parameters."""
        return {p: getattr(self, p) for p in PARAMS}

    def to_dict(self) -> dict:
        """The three parameters, plus the collider unless it is the default (FCC-ee).
        Design(**d.to_dict()) == d."""
        d = self.parameters()
        if self.collider != colliders.DEFAULT:
            d["collider"] = self.collider
        return d

    @property
    def run_name(self) -> str:
        """Run directory name: the collider's prefix (none for FCC-ee), the three
        parameters, then the first 6 characters of the hash (so designs that round to the
        same name stay apart), e.g. r13.70mm_mat0.330pctX0_res3.00um_1f58ca."""
        return (f"{self.config.run_prefix}r{self.inner_radius_mm:.2f}mm_"
                f"mat{self.material_x0_percent:.3f}pctX0_"
                f"res{self.hit_resolution_um:.2f}um_{self.hash[:6]}")

    @property
    def hash(self) -> str:
        """Stable identifier: the three parameters, plus the collider unless FCC-ee."""
        key = {k: round(float(v), 6) for k, v in self.parameters().items()}
        if self.collider != colliders.DEFAULT:
            key["collider"] = self.collider
        text = json.dumps(key, sort_keys=True)
        return hashlib.sha256(text.encode()).hexdigest()[:12]


def baseline(collider: str = colliders.DEFAULT) -> Design:
    """The collider's reference detector, in design units."""
    return Design(**colliders.get(collider).baseline, collider=collider)


# The stock IDEA card's innermost layer (r = 0.0137 m, w = 0.000309 m of
# silicon, 3e-06 m resolution) expressed in design units.
BASELINE = baseline("fcc-ee")


def card_values(design: Design) -> dict[str, str]:
    """Card text for each placeholder, converted to the card's SI units."""
    si = {
        "inner_radius_mm": design.inner_radius_mm / 1e3,
        "material_x0_percent": design.material_x0_percent / 100 * design.config.silicon_x0_m,
        "hit_resolution_um": design.hit_resolution_um / 1e6,
    }
    return {name: CARD_FORMAT.format(value) for name, value in si.items()}


def render_card(design: Design, template: Path | None, output: Path) -> Path:
    """Fill the @@name@@ placeholders of a card template and write the card.

    template=None uses the design's collider template (design.config.template).
    """
    template = Path(template) if template is not None else design.config.template
    text = template.read_text()
    values = card_values(design)
    for name in PARAMS:
        placeholder = f"@@{name}@@"
        if placeholder not in text:
            raise ValueError(f"{template} has no placeholder {placeholder}")
        text = text.replace(placeholder, values[name])
    if "@@" in text:
        raise ValueError(f"{template} has placeholders that Design does not fill")
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(text)
    return output
