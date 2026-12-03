"""Differentiable analytic track-parameter resolution for a barrel tracker.

The same quantity Delphes' TrackCovariance computes for a design (the covariance of
the fitted track parameters, from measurement errors and multiple scattering), written
in JAX so it is differentiable in every geometry and material parameter.

Transverse plane only. A track from near the origin is a circle with parameters
(d0, phi0, kappa): signed transverse impact parameter, azimuth at closest approach and
signed curvature kappa = 0.2998 B / pT (1/m). Its azimuth at radius r is

    phi(r) = phi0 + asin( (kappa (r^2 + d0^2) + 2 d0) / (2 r (1 + kappa d0)) ),

so a layer measuring r*phi with resolution sigma_i contributes the row
A_i = d(r*phi)/d(d0, phi0, kappa) at (0, 0, kappa).

Multiple scattering in material at radius r_j (Highland, projected angle theta0_j, with
the material path length x / (sin(theta) cos(psi_j)), psi the angle between the track and
the radial direction) has two independent components, as in Delphes' SolTrack:

- transverse: the azimuthal direction turns by theta0_j / sin(theta);
- longitudinal: the polar angle turns by theta0_j, which changes pT by
  pT * theta0_j * cot(theta), so kappa by -kappa * theta0_j * cot(theta).

Beyond r_j the track is a new circle through the same point. Its parameters are
differentiated with respect to each kick (exactly, by automatic differentiation of
the circle through a point with a given direction and curvature), and a later
measurement moves by l_ij = A_i . d(params)/d(kick_j). For small arcs the transverse
lever arm is (s_i - s_j) / cos(psi_i), s the transverse arc length; at low momentum
the exact form matters (at 1 GeV in IDEA the small-arc form underestimates sigma_d0 by
about 25 %, through spurious d0 information from the drift chamber). The covariance of
the measurements is

    V_ik = sigma_i^2 delta_ik + sum_j kick_j^2 l_ij l_kj ,

and the track-parameter covariance is the generalised least-squares result
C = (A^T V^-1 A)^-1, which is what an optimal fit or a Kalman filter achieves.

Not included: energy loss, the z measurements and the (small) z coupling of stereo
layers, hit inefficiency, pattern recognition. Layers that the track does not reach
(kappa r / 2 >= 1, or |z| at that radius outside the layer) carry no measurement and
no material.

Units: metres, tesla, GeV; material as a fraction of a radiation length at normal
incidence.
"""
from __future__ import annotations

from typing import NamedTuple

import jax
import jax.numpy as jnp

jax.config.update("jax_enable_x64", True)

MUON_MASS = 0.10566  # GeV
_NO_INFO_SIGMA = 1.0e3  # m: resolution given to layers a track does not reach


class Tracker(NamedTuple):
    """A barrel tracker.

    Measurement layers: radii, sigma (r*phi resolution) and x_over_x0, one entry each.
    Scattering-only material (beam pipe, cans, magnet): passive_radii, passive_x_over_x0.
    Optional half-lengths (m) let a layer drop out at small polar angles; None = infinite.
    """

    radii: jnp.ndarray
    sigma: jnp.ndarray
    x_over_x0: jnp.ndarray
    passive_radii: jnp.ndarray
    passive_x_over_x0: jnp.ndarray
    b_field: float
    half_length: jnp.ndarray | None = None
    passive_half_length: jnp.ndarray | None = None


def simple_tracker(radii, sigma, x_over_x0, beampipe_radius, beampipe_x_over_x0, b_field):
    """A tracker with only a beam pipe as passive material (scalars broadcast)."""
    radii = jnp.asarray(radii, dtype=float)
    n = radii.shape[0]
    return Tracker(radii, jnp.broadcast_to(jnp.asarray(sigma, dtype=float), (n,)),
                   jnp.broadcast_to(jnp.asarray(x_over_x0, dtype=float), (n,)),
                   jnp.array([beampipe_radius], dtype=float),
                   jnp.array([beampipe_x_over_x0], dtype=float), float(b_field))


def highland_theta0(p, x_over_x0, mass=MUON_MASS):
    """Projected multiple-scattering angle (rad) for momentum p (GeV), material x/X0
    (Highland, PDG form with beta^2 in the logarithm, as Delphes' SolTrack)."""
    x = jnp.clip(x_over_x0, 1e-12, None)
    beta = p / jnp.sqrt(p**2 + mass**2)
    return 0.0136 / (beta * p) * jnp.sqrt(x) * jnp.clip(1.0 + 0.038 * jnp.log(x / beta**2), 0.0, None)


def _params_after_kick(r, kappa, d_psi, d_krel):
    """(d0, phi0, kappa) of the circle that leaves the reference circle (0, 0, kappa) at
    radius r with its direction turned by d_psi and its curvature scaled by 1 + d_krel."""
    phi_r = jnp.arcsin(kappa * r / 2.0)
    psi = 2.0 * phi_r + d_psi                    # direction of motion at r, plus the kick
    k2 = kappa * (1.0 + d_krel)
    x, y = r * jnp.cos(phi_r), r * jnp.sin(phi_r)
    cx, cy = x - jnp.sin(psi) / k2, y + jnp.cos(psi) / k2   # centre: (d0 + 1/k)(-sin phi0, cos phi0)
    s = jnp.sign(k2)
    return jnp.array([s * jnp.hypot(cx, cy) - 1.0 / k2, jnp.arctan2(s * cy, s * cx) - jnp.pi / 2, k2])


# d(params)/d(transverse kick), d(params)/d(relative curvature change), each shape (3,)
_kick_derivatives = jax.jacfwd(_params_after_kick, argnums=(2, 3))


def _phi(params, r):
    d0, phi0, kappa = params
    arg = (kappa * (r**2 + d0**2) + 2.0 * d0) / (2.0 * r * (1.0 + kappa * d0))
    return phi0 + jnp.arcsin(arg)


def _reach(trk: Tracker, r, half_length, kappa, theta):
    """True where the track crosses the cylinder of radius r inside its half-length."""
    ok = jnp.abs(kappa) * r / 2.0 < 0.999
    if half_length is not None:
        ok &= jnp.abs(r / jnp.tan(theta)) <= half_length
    return ok


def _geometry(trk: Tracker, pt, theta):
    """Design matrix, sigma, and the scattering ingredients for one (pT, theta)."""
    kappa = 0.2998 * trk.b_field / pt
    reach_m = _reach(trk, trk.radii, trk.half_length, kappa, theta)
    # Rows of A: derivative of the r*phi measurement w.r.t. (d0, phi0, kappa).
    r_safe = jnp.where(reach_m, trk.radii, 1e-3)
    jac = jax.vmap(lambda r: r * jax.jacfwd(_phi)(jnp.array([0.0, 0.0, kappa]), r))(r_safe)
    sigma = jnp.where(reach_m, trk.sigma, _NO_INFO_SIGMA)

    # Scatterers: passive material, then the measurement layers themselves.
    r_s = jnp.concatenate([trk.passive_radii, trk.radii])
    x_s = jnp.concatenate([trk.passive_x_over_x0, trk.x_over_x0])
    hl_s = None
    if trk.half_length is not None or trk.passive_half_length is not None:
        hl_p = trk.passive_half_length if trk.passive_half_length is not None else jnp.full(trk.passive_radii.shape, jnp.inf)
        hl_m = trk.half_length if trk.half_length is not None else jnp.full(trk.radii.shape, jnp.inf)
        hl_s = jnp.concatenate([hl_p, hl_m])
    reach_s = _reach(trk, r_s, hl_s, kappa, theta)
    r_s_safe = jnp.where(reach_s, r_s, 1e-3)

    sin_t = jnp.sin(theta)
    p = pt / sin_t
    cos_psi = jnp.cos(jnp.arcsin(jnp.clip(kappa * r_s_safe / 2.0, -0.999, 0.999)))
    theta0 = jnp.where(reach_s, highland_theta0(p, x_s / (sin_t * cos_psi)), 0.0)

    # Exact (linear-order) effect of each scatterer's kicks on every later measurement.
    d_psi, d_krel = jax.vmap(lambda r: _kick_derivatives(r, kappa, 0.0, 0.0))(r_s_safe)  # (n_s, 3) each
    later = (r_s[None, :] < trk.radii[:, None]) & reach_m[:, None]
    lever = jnp.concatenate([jnp.where(later, jac @ d_psi.T, 0.0), jnp.where(later, jac @ d_krel.T, 0.0)], axis=1)
    # Transverse kick: direction turns by theta0 / sin(theta); longitudinal kick:
    # dpT / pT = theta0 cot(theta), i.e. relative curvature change -theta0 cot(theta).
    kick = jnp.concatenate([theta0 / sin_t, theta0 * jnp.cos(theta) / sin_t])
    return jac, sigma, lever, kick, kappa


def design_matrix(trk: Tracker, pt, theta=jnp.pi / 2):
    """Rows d(r*phi_i)/d(d0, phi0, kappa), shape (n_layers, 3)."""
    return _geometry(trk, pt, theta)[0]


def measurement_covariance(trk: Tracker, pt, theta=jnp.pi / 2):
    """Covariance V of the r*phi measurements, including multiple scattering."""
    _, sigma, lever, kick, _ = _geometry(trk, pt, theta)
    return jnp.diag(sigma**2) + jnp.einsum("ij,j,kj->ik", lever, kick**2, lever)


def track_covariance(trk: Tracker, pt, theta=jnp.pi / 2):
    """3x3 covariance of (d0 [m], phi0 [rad], kappa [1/m])."""
    jac, sigma, lever, kick, _ = _geometry(trk, pt, theta)
    v = jnp.diag(sigma**2) + jnp.einsum("ij,j,kj->ik", lever, kick**2, lever)
    info = jac.T @ jnp.linalg.solve(v, jac)
    return jnp.linalg.inv(info)


def resolutions(trk: Tracker, pt, theta=jnp.pi / 2):
    """Return (sigma_d0 [m], sigma_pT / pT)."""
    cov = track_covariance(trk, pt, theta)
    kappa = 0.2998 * trk.b_field / pt
    return jnp.sqrt(cov[0, 0]), jnp.sqrt(cov[2, 2]) / jnp.abs(kappa)


# Vectorised over transverse momenta: arrays of shape (n_pt,).
resolutions_vs_pt = jax.vmap(resolutions, in_axes=(None, 0, None))
