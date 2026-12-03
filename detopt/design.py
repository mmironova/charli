"""A detector design point and its rendering into a Delphes card.

The three parameters describe the innermost barrel layer of the IDEA vertex
detector (the first ``VTXLOW`` line of the ``TrackCovariance`` geometry in
``cards/idea_template.tcl``). All other layers stay as in the stock card.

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
scattering), so the template keeps ``X0 = SILICON_X0_M = 0.0937 m`` fixed and
the design sets ``w``. A percentage of X0 is therefore a silicon-equivalent
thickness: 0.1 % X0 = 93.7 um of silicon.

Resolution: the same value is written to both measurement sides of the layer
(the stock card uses 3 um for both).

Numbers are written with ``CARD_FORMAT`` (9 significant digits, ``%g`` style).
This reproduces the stock card's own spelling ("0.0137", "0.000309", "3e-06"),
so rendering ``BASELINE`` gives back the stock card byte for byte.

Five-layer designs
------------------
``outer_layers`` (default None) optionally sets the other four vertex barrel layers
(VTXLOW 2-3, VTXHIGH 1-2), as (radius mm, material % X0, resolution um) each, in the
same units. These rows have no placeholders (so the template and every three-parameter
card stay byte for byte as they are); ``card_text`` rewrites them. In a five-layer design
every vertex barrel's half-length scales with its radius relative to the stock card
(same polar-angle coverage, as in difftracker.vertex), the innermost layer's included;
disks, fillers and everything else stay as in the stock card. A three-parameter design
has the same hash, run name and design.json as before this option existed.
"""

from __future__ import annotations

import hashlib
import json
import re
from dataclasses import asdict, dataclass
from pathlib import Path

# Radiation length of silicon as used for every silicon layer of the stock
# IDEA card (and kept fixed in cards/idea_template.tcl), in metres.
SILICON_X0_M = 0.0937

CARD_FORMAT = "{:.9g}"

# Allowed range for each parameter: engineering and technology limits of the
# IDEA inner vertex layer. Sources (all read directly; page = PDF page; local
# copies in /global/cfs/cdirs/atlas/mironova/detector_opt/refs/):
#
#   [IDEA]    IDEA detector concept paper, arXiv:2502.21223
#   [VXD]     FCC-ee vertexing requirements/challenges, arXiv:2502.04071
#   [MD3]     ARCADIA MD3 test beam, arXiv:2602.15450
#   [CE65]    CE-65v2 test beam, arXiv:2502.04070
#   [FASTPIX] FASTPIX test beam, arXiv:2306.05938
#   [k4geo]   k4geo 00-24 in Key4hep 2026-04-08, FCCee/IDEA/compact/IDEA_o1_v0{1,3}
#   [fcccfg]  HEP-FCC/FCC-config, branch winter2023, FCCee/Delphes/card_IDEA*.tcl
#             (the official winter2023 IDEA detector variations)
#
# inner_radius_mm: 13.7 to 17.5 mm
#   - Lower: beam pipe outer radius 11.7 mm [VXD p.2] plus the 2 mm radial
#     clearance needed to insert the layer: "To allow 2 mm radial clearance for
#     its insertion, the first layer is located at a radius of 13.7 mm"
#     [IDEA p.8]. (k4geo's comment attributes the move from 12 mm to "cooling
#     issues"; the IDEA paper gives the clearance reason.) Smaller radii, e.g.
#     CLD's 12.5 mm [VXD p.4] or the winter2023 card's 12.0 mm [fcccfg], would
#     need less clearance or a smaller beam pipe and are beyond baseline.
#   - Upper: 17.5 mm, the inner layer of the earlier IDEA design built around a
#     15 mm beam pipe [k4geo, IDEA_o1_v01]. FCC's largest radius variation is
#     17 mm [fcccfg, shiftVXDr_plus500um]. Layer 2 sits at 23.7 mm.
#
# material_x0_percent: 0.075 to 0.66 % X0
#   - Baseline: 0.25 % X0 per layer at normal incidence, about 20 % more on
#     average from stave overlaps [IDEA p.9]; requirement <= 0.3 % X0/layer
#     [VXD p.3]. The stock card has 0.309 mm Si = 0.330 % X0.
#   - Lower: ultra-light (curved, ITS3-like) option, "about 0.075% of X0 at
#     normal incidence" per layer [IDEA p.11]; also FCC's lightest variation,
#     0.075 % X0 [fcccfg, lighterVXD_75pc].
#   - Upper: FCC's heaviest variation doubles the inner-layer material
#     [fcccfg, heavierVTXLOW_100pc]; applied to the stock card, 0.66 % X0.
#
# hit_resolution_um: 2.0 to 6.0 um
#   - Baseline 3 um is the FCC-ee requirement [VXD p.3], not yet achieved by
#     the IDEA reference sensor: ARCADIA and MOSAIX resolutions "are only
#     ~5 um" [VXD p.6]; ARCADIA MD3 minimum residual width 4.6-4.7 um at
#     25 um pitch [MD3 p.6].
#   - Lower: best measured MAPS resolutions, < 2 um at 15 um pitch (CE-65v2
#     standard process) [CE65 p.6] and RMS 1.89 +- 0.04 um at 10 um pitch
#     [FASTPIX p.10]. FCC's 1 um variation [fcccfg] has no measured basis.
#   - Upper: 6 um, FCC's worse-resolution variation [fcccfg,
#     worse_singlehitReso_100pc]; covers today's ARCADIA (~4.7-5 um).
BOUNDS = {
    "inner_radius_mm": (13.7, 17.5),
    "material_x0_percent": (0.075, 0.66),
    "hit_resolution_um": (2.0, 6.0),
}

# Outer limits for "beyond baseline" scan points. A design between BOUNDS and
# EXTENDED_BOUNDS can be built, but evaluate() only runs it when asked to
# (--beyond-baseline), and result.json records beyond_baseline = true.
#
# inner_radius_mm down to 12.5 mm: CLD's first layer radius [VXD p.4]. For
#   IDEA this needs less than the 2 mm insertion clearance or a smaller beam
#   pipe. The vertexing paper's "advanced VXD" table lists a smaller r_min,
#   together with better resolution and a lighter vertex detector and beam
#   pipe, as the way to a "~2 reduction of sigma_d0" [VXD p.5, Table 3].
EXTENDED_BOUNDS = {
    **BOUNDS,
    "inner_radius_mm": (12.5, BOUNDS["inner_radius_mm"][1]),
}


# --- All five vertex barrel layers (used by difftracker's layout optimisation only) -------
# A Design (and detopt.evaluate) varies layer 1 only; these extend its bounds to the other
# barrel layers of the card (VTXLOW 2-3 at 23.7 and 34.0 mm, VTXHIGH at 141 and 315 mm).
# Sources as above, plus [IDEA] Table 1 p.10, Table 2 p.11, pp.9, 11, 15.
#
# Baseline: the stock card's values (radius mm, % X0, um). The IDEA paper places the middle
# barrel at 130 mm [IDEA Table 1 p.10] (k4geo o1_v03 hits: 131 mm); the card has 141 mm.
VERTEX_BASELINE = {
    "radius_mm": (13.7, 23.7, 34.0, 141.0, 315.0),
    "material_x0_percent": (100 * 0.000309 / SILICON_X0_M,) * 3 + (100 * 0.000415 / SILICON_X0_M,) * 2,
    "hit_resolution_um": (3.0, 3.0, 3.0, 3.0, 7.0),
}
#
# Radii: free and ordered inside the vertex volume, at least VERTEX_MIN_GAP_MM apart.
#   - Inner edge: layer 1's bound, 13.7 mm (12.5 mm beyond baseline), see above.
#   - Outer edge: 340 mm. The drift chamber starts at 350 mm [IDEA p.15] (its inner wall
#     at 345 mm in the card); 5 mm are left for the outer barrel's support and services
#     (an assumption, no source).
#   - Minimum gap 1.6 mm: the radial offset of the two half-layers of layer 3, 34 and
#     35.6 mm [IDEA p.9].
#   - Layer lengths scale with radius (same polar-angle coverage), see difftracker/vertex.py.
VERTEX_ENVELOPE_MM = (13.7, 340.0)
VERTEX_ENVELOPE_EXTENDED_MM = (12.5, 340.0)
VERTEX_MIN_GAP_MM = 1.6
#
# Material and resolution per layer (the technology goes with the layer, not its radius):
#   - Layers 1-3 (inner barrel, MAPS staves): as layer 1 above.
#   - Layers 4-5 (middle and outer barrel, ATLASpix3-like hybrid modules, 150 x 50 um^2
#     pixels, 50 um sensors [IDEA p.11]):
#       material 0.25 to 0.886 % X0: lower, the IDEA stave design's 0.25 % X0 per layer at
#       normal incidence [IDEA p.9] (the target of <= 0.3 % X0 per layer is for every
#       layer [VXD p.2]); upper, twice the card's 0.443 % X0, as FCC's heavier variation
#       does for the inner layers [fcccfg].
#       No per-layer % X0 of these modules is published: the FCC Feasibility Study gives
#       "about 1% of a radiation length at normal incidence" for the whole outer vertex
#       detector [arXiv:2505.00272 p.142], i.e. ~0.5 % per layer, inside the bounds.
#       resolution 3 to 14.4 um: lower, the 3 um requirement [VXD Table 1 p.2] (the card's
#       middle-barrel value); upper, binary readout of the 50 um pitch, 50 / sqrt(12).
#       Measured ATLASPix3 (150 um thick, DESY telescope): upper bounds 11.4 / 12.5 um for
#       one- / two-pixel clusters in the 50 um direction [Andreazza et al., JINST 20 (2025)
#       C08010 p.3], 10.6 um for ATLASPix3.1 [arXiv:2501.16887 p.4]; the card's 7 um outer
#       barrel is below what is measured.
N_VERTEX_LAYERS = 5
VERTEX_KEYS = ("radius_mm", "material_x0_percent", "hit_resolution_um")
VERTEX_LAYER_BOUNDS = {
    "material_x0_percent": ((0.075, 0.66),) * 3 + ((0.25, 0.886),) * 2,
    "hit_resolution_um": ((2.0, 6.0),) * 3 + ((3.0, 14.4),) * 2,
}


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
    """A design point. Its identity (hash) is the three parameters only."""

    inner_radius_mm: float
    material_x0_percent: float
    hit_resolution_um: float
    # layers 2-5: ((radius_mm, material_x0_percent, hit_resolution_um), ...) or None
    outer_layers: tuple | None = None

    def __post_init__(self) -> None:
        outside = _within(self, EXTENDED_BOUNDS)
        if self.outer_layers is not None:
            layers = tuple(tuple(float(v) for v in layer) for layer in self.outer_layers)
            object.__setattr__(self, "outer_layers", layers)
            outside += _outer_layer_problems(self)
        if outside:
            raise ValueError("; ".join(outside))

    @classmethod
    def from_layers(cls, radius_mm, material_x0_percent, hit_resolution_um) -> "Design":
        """A five-layer design from per-layer sequences (layer 1 first)."""
        r, x, s = (list(map(float, v)) for v in (radius_mm, material_x0_percent, hit_resolution_um))
        if not len(r) == len(x) == len(s) == N_VERTEX_LAYERS:
            raise ValueError(f"need {N_VERTEX_LAYERS} values per parameter")
        return cls(r[0], x[0], s[0], tuple(zip(r[1:], x[1:], s[1:])))

    def layers(self) -> tuple[tuple[float, float, float], ...]:
        """(radius_mm, material_x0_percent, hit_resolution_um) of all five vertex barrel
        layers; layers 2-5 from the stock card when outer_layers is None."""
        first = (self.inner_radius_mm, self.material_x0_percent, self.hit_resolution_um)
        rest = self.outer_layers or tuple(zip(*(VERTEX_BASELINE[k][1:] for k in VERTEX_KEYS)))
        return (first,) + tuple(rest)

    @property
    def beyond_baseline(self) -> bool:
        """True if any parameter is outside BOUNDS (but inside EXTENDED_BOUNDS)."""
        return bool(_within(self, BOUNDS))

    def check_allowed(self, beyond_baseline: bool = False) -> None:
        """Raise unless the design is within BOUNDS, or beyond_baseline is allowed."""
        outside = _within(self, BOUNDS)
        if outside and not beyond_baseline:
            raise ValueError(
                "; ".join(outside)
                + " (beyond baseline: pass --beyond-baseline to run it anyway)"
            )

    def to_dict(self) -> dict:
        """The fields; outer_layers only when set (as lists), so a three-parameter
        design's dict, hash and design.json are as before."""
        d = asdict(self)
        if self.outer_layers is None:
            del d["outer_layers"]
        else:
            d["outer_layers"] = [list(layer) for layer in self.outer_layers]
        return d

    @property
    def run_name(self) -> str:
        """Run directory name: the three parameters, then the first 6 characters of the
        hash (so designs that round to the same name stay apart), e.g.
        r13.70mm_mat0.330pctX0_res3.00um_1f58ca."""
        five = "_vtx5" if self.outer_layers is not None else ""
        return (f"r{self.inner_radius_mm:.2f}mm_mat{self.material_x0_percent:.3f}pctX0_"
                f"res{self.hit_resolution_um:.2f}um{five}_{self.hash[:6]}")

    @property
    def hash(self) -> str:
        """Stable identifier of the parameters (rounded to 1e-6)."""
        d = {k: round(float(v), 6) for k, v in self.to_dict().items() if k != "outer_layers"}
        if self.outer_layers is not None:
            d["outer_layers"] = [[round(v, 6) for v in layer] for layer in self.outer_layers]
        return hashlib.sha256(json.dumps(d, sort_keys=True).encode()).hexdigest()[:12]


# The stock IDEA card's innermost layer (r = 0.0137 m, w = 0.000309 m of
# silicon, 3e-06 m resolution) expressed in design units.
BASELINE = Design(
    inner_radius_mm=13.7,
    material_x0_percent=100 * 0.000309 / SILICON_X0_M,  # 0.32977... % X0
    hit_resolution_um=3.0,
)


def parse_outer_layers(text: str | None):
    """outer_layers from "r/x/s,r/x/s,r/x/s,r/x/s" (layers 2-5, design units), or None
    for an empty string or None; the command-line and designs-file spelling."""
    if not text:
        return None
    return tuple(tuple(float(v) for v in layer.split("/")) for layer in text.split(","))


def format_outer_layers(design: Design) -> str:
    """Inverse of parse_outer_layers ("" for a three-parameter design)."""
    if design.outer_layers is None:
        return ""
    return ",".join("/".join(f"{v:.9g}" for v in layer) for layer in design.outer_layers)


def card_values(design: Design) -> dict[str, str]:
    """Card text for each placeholder, converted to the card's SI units."""
    si = {
        "inner_radius_mm": design.inner_radius_mm / 1e3,
        "material_x0_percent": design.material_x0_percent / 100 * SILICON_X0_M,
        "hit_resolution_um": design.hit_resolution_um / 1e6,
    }
    return {name: CARD_FORMAT.format(value) for name, value in si.items()}


def card_text(design: Design, text: str, source: str = "template") -> str:
    """Card text of a design: the @@name@@ placeholders filled, and for a five-layer
    design the vertex barrel rows rewritten (see the module docstring)."""
    for name, value in card_values(design).items():
        placeholder = f"@@{name}@@"
        if placeholder not in text:
            raise ValueError(f"{source} has no placeholder {placeholder}")
        text = text.replace(placeholder, value)
    if "@@" in text:
        raise ValueError(f"{source} has placeholders that Design does not fill")
    if design.outer_layers is not None:
        text = _set_vertex_layers(design, text, source)
    return text


def render_card(design: Design, template: Path, output: Path) -> Path:
    """Fill the @@name@@ placeholders of a card template and write the card."""
    text = card_text(design, template.read_text(), str(template))
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(text)
    return output


# A vertex barrel row of the TrackCovariance geometry: type 1, label VTXLOW or VTXHIGH, then
# zmin zmax r w X0 n_meas stereo_up stereo_down reso_up reso_down flag.
_VERTEX_ROW = re.compile(r"^(\s*)1 (VTXLOW|VTXHIGH) (.*)$", re.M)


def _set_vertex_layers(design: Design, text: str, source: str) -> str:
    rows = list(_VERTEX_ROW.finditer(text))
    if len(rows) != N_VERTEX_LAYERS:
        raise ValueError(f"{source} has {len(rows)} vertex barrel rows, expected {N_VERTEX_LAYERS}")
    if any(len(m.group(3).split()) != 11 for m in rows):
        raise ValueError(f"{source}: unexpected vertex barrel row")
    by_radius = sorted(rows, key=lambda m: float(m.group(3).split()[2]))  # layer k = k-th by radius
    new = {}
    for k, (m, (r_mm, pct, um)) in enumerate(zip(by_radius, design.layers())):
        cols = m.group(3).split()
        scale = r_mm / VERTEX_BASELINE["radius_mm"][k]
        cols[0] = CARD_FORMAT.format(float(cols[0]) * scale)
        cols[1] = CARD_FORMAT.format(float(cols[1]) * scale)
        cols[2] = CARD_FORMAT.format(r_mm / 1e3)
        cols[3] = CARD_FORMAT.format(pct / 100 * float(cols[4]))
        cols[8] = cols[9] = CARD_FORMAT.format(um / 1e6)
        new[m.start()] = f"{m.group(1)}1 {m.group(2)} " + " ".join(cols)
    out, end = [], 0
    for m in rows:  # rebuild in text order
        out.append(text[end:m.start()] + new[m.start()])
        end = m.end()
    return "".join(out) + text[end:]


def _outer_layer_problems(design: Design) -> list[str]:
    """Why layers 2-5 of a five-layer design are not allowed (empty if they are): four
    layers, radii ordered inside VERTEX_ENVELOPE_MM at least VERTEX_MIN_GAP_MM apart
    (from layer 1 on), material and resolution inside VERTEX_LAYER_BOUNDS."""
    if len(design.outer_layers) != N_VERTEX_LAYERS - 1 or any(len(l) != 3 for l in design.outer_layers):
        return [f"outer_layers needs {N_VERTEX_LAYERS - 1} layers of (radius_mm, material_x0_percent, hit_resolution_um)"]
    problems = []
    layers = design.layers()
    radii = [l[0] for l in layers]
    for k in range(1, N_VERTEX_LAYERS):
        if radii[k] - radii[k - 1] < VERTEX_MIN_GAP_MM - 1e-9:
            problems.append(f"layer {k + 1} radius {radii[k]} mm is less than {VERTEX_MIN_GAP_MM} mm outside layer {k}")
        for (name, bounds), value in zip(VERTEX_LAYER_BOUNDS.items(), layers[k][1:]):
            low, high = bounds[k]
            if not low - 1e-9 <= value <= high + 1e-9:
                problems.append(f"layer {k + 1} {name}={value} is outside [{low}, {high}]")
    if radii[-1] > VERTEX_ENVELOPE_MM[1] + 1e-9:
        problems.append(f"layer {N_VERTEX_LAYERS} radius {radii[-1]} mm is outside the vertex envelope {VERTEX_ENVELOPE_MM}")
    return problems
