"""Five-parameter track covariance for barrel layers and disks, as Delphes' TrackCovariance.

Track parameters (d0, phi0, kappa, z0, t): signed transverse impact parameter, azimuth at
closest approach, signed curvature kappa = 0.2998 B / pT (1/m), z at closest approach and
t = cot(theta). With s the transverse arc length from the point of closest approach, the
trajectory is

    x(s) = -d0 sin(phi0) + (sin(phi0 + kappa s) - sin(phi0)) / kappa
    y(s) =  d0 cos(phi0) - (cos(phi0 + kappa s) - cos(phi0)) / kappa
    z(s) =  z0 + t s.

Layers are barrels (radius r, z range) or disks (position z, radius range), each with
material x/X0 at normal incidence and up to two measurements ("sides"), as rows of the
card's DetectorGeometry table:

- barrel side with stereo angle a: cos(a) * (r phi) - sin(a) * z at the crossing of r;
- disk, upper side: r phi; lower side: r, at the crossing of z.

A measurement's row of the design matrix is the derivative of the crossing point (which
moves along the trajectory when the parameters change) projected on the measurement
direction, as Delphes' TrkUtil::derRphi_R, derZ_R, derRphi_Z and derR_Z, here by
automatic differentiation.

Multiple scattering (Highland, beta^2 in the logarithm) at every layer the track crosses,
with the path length x / |cos(angle to the layer normal)|, has two independent
components: the transverse direction turns by theta0 / sin(theta), and the polar angle
turns by theta0 (which also changes pT, so kappa). Beyond the layer the track is a new
helix through the same point; its parameters are differentiated with respect to each
kick, and every measurement further along the trajectory (larger s) moves by its row
times that derivative. The measurement covariance V and the generalised least-squares
covariance C = (A^T V^-1 A)^-1 follow as in difftracker.model, which is this model's
transverse-plane limit near theta = 90 degrees.

Reach (Delphes' SolTrack::HitLayer): a barrel is crossed if kappa r / 2 < 1 and z at r is
inside its z range; a disk if it lies ahead of the particle, kappa s / 2 < 1 and r at
that z is inside its radius range. Layers not crossed carry no measurement and no
material. Loopers beyond the first crossing are not followed.

Not included: energy loss, hit inefficiency, pattern recognition.
Units: metres, tesla, GeV, radians.
"""
from __future__ import annotations

from typing import NamedTuple

import jax
import jax.numpy as jnp

from .model import MUON_MASS, highland_theta0

jax.config.update("jax_enable_x64", True)

_NO_INFO_SIGMA = 1.0e3  # m: resolution given to measurements the track does not make
# Weak prior information on (d0, phi0, kappa, z0, t), so that parameters no layer measures
# come out with an error of ~10 (m, rad, 1/m, m, 1) instead of a singular matrix.
_PRIOR_INFO = jnp.full(5, 1.0e-2)


class Detector(NamedTuple):
    """Layers (n) and measurements (m) of a tracker.

    is_disk, pos (barrel radius or disk z), lo/hi (z range of a barrel, radius range of a
    disk), x_over_x0: one entry per layer. m_layer (index of its layer), m_side (0 upper,
    1 lower), m_stereo, m_sigma: one entry per measurement.
    """

    is_disk: jnp.ndarray
    pos: jnp.ndarray
    lo: jnp.ndarray
    hi: jnp.ndarray
    x_over_x0: jnp.ndarray
    m_layer: jnp.ndarray
    m_side: jnp.ndarray
    m_stereo: jnp.ndarray
    m_sigma: jnp.ndarray
    b_field: float


def _xy(par, s):
    d0, phi0, k = par[0], par[1], par[2]
    return jnp.array([-d0 * jnp.sin(phi0) + (jnp.sin(phi0 + k * s) - jnp.sin(phi0)) / k,
                      d0 * jnp.cos(phi0) - (jnp.cos(phi0 + k * s) - jnp.cos(phi0)) / k])


def _s_at_r(par, r):
    d0, k = par[0], par[2]
    return 2.0 * jnp.arcsin(0.5 * k * jnp.sqrt((r**2 - d0**2) / (1.0 + k * d0))) / k


def _crossing(par, is_disk, pos):
    """(x, y, z) where the helix crosses the layer (barrel radius or disk z = pos)."""
    # both branches with inputs that are valid for them (reverse-mode gradients pass
    # through the branch jnp.where does not select, and 0 * nan = nan)
    s_d = (jnp.where(is_disk, pos, par[3] + 1e-3 * par[4]) - par[3]) / par[4]
    s = jnp.where(is_disk, s_d, _s_at_r(par, jnp.where(is_disk, 1e-3, pos)))
    xy = _xy(par, s)
    return jnp.array([xy[0], xy[1], jnp.where(is_disk, pos, par[3] + par[4] * s)])


def _params_after_kick(xyz, s, kappa, theta, d_psi, d_theta):
    """Parameters of the helix leaving the reference helix (0, 0, kappa, 0, cot theta) at
    point xyz (arc length s) with its transverse direction turned by d_psi and its polar
    angle by d_theta (|p| fixed: pT and so kappa change with the polar angle)."""
    psi = kappa * s + d_psi
    th = theta + d_theta
    k2 = kappa * jnp.sin(theta) / jnp.sin(th)
    t2 = jnp.cos(th) / jnp.sin(th)
    cx, cy = xyz[0] - jnp.sin(psi) / k2, xyz[1] + jnp.cos(psi) / k2  # centre: (d0 + 1/k)(-sin phi0, cos phi0)
    sg = jnp.sign(k2)
    d0 = sg * jnp.hypot(cx, cy) - 1.0 / k2
    phi0 = jnp.arctan2(sg * cy, sg * cx) - jnp.pi / 2
    s2 = (psi - phi0) / k2  # arc length on the new helix from its closest approach to xyz
    return jnp.array([d0, phi0, k2, xyz[2] - t2 * s2, t2])


_kick_derivatives = jax.jacfwd(_params_after_kick, argnums=(4, 5))


def _geometry(det: Detector, pt, theta, mass):
    kappa = 0.2998 * det.b_field / pt
    t = jnp.cos(theta) / jnp.sin(theta)
    t_safe = jnp.where(jnp.abs(t) > 1e-9, t, 1e-9)
    ref = jnp.array([0.0, 0.0, kappa, 0.0, t_safe])

    # Crossing of every layer by the reference track, and whether it happens.
    s_barrel = _s_at_r(ref, jnp.where(det.is_disk, 1e-3, jnp.minimum(det.pos, 1.998 / kappa)))
    s_disk = jnp.where(det.is_disk, det.pos / t_safe, 1e-3)
    s = jnp.where(det.is_disk, s_disk, s_barrel)
    z_barrel = t * s_barrel
    r_disk = 2.0 * jnp.abs(jnp.sin(0.5 * kappa * s_disk) / kappa)
    reach_barrel = (kappa * det.pos / 2 < 1.0) & (z_barrel > det.lo) & (z_barrel < det.hi)
    reach_disk = (s_disk > 0) & (kappa * s_disk / 2 < 1.0) & (r_disk > det.lo) & (r_disk < det.hi)
    reach = jnp.where(det.is_disk, reach_disk, reach_barrel)
    s_safe = jnp.where(reach, s, 1e-3)
    pos_safe = jnp.where(reach, det.pos, jnp.where(det.is_disk, t_safe * 1e-3, 1e-3))

    # Design matrix: derivative of the crossing point, projected on the measurement direction.
    dx = jax.vmap(jax.jacfwd(_crossing), in_axes=(None, 0, 0))(ref, det.is_disk, pos_safe)  # (n, 3, 5)
    xyz = jax.vmap(lambda s_: jnp.append(_xy(ref, s_), t_safe * s_))(s_safe)               # (n, 3)
    rho = jnp.hypot(xyz[:, 0], xyz[:, 1])
    e_rphi = jnp.stack([-xyz[:, 1] / rho, xyz[:, 0] / rho, jnp.zeros_like(rho)], axis=1)
    e_r = jnp.stack([xyz[:, 0] / rho, xyz[:, 1] / rho, jnp.zeros_like(rho)], axis=1)
    e_z = jnp.array([0.0, 0.0, 1.0])
    li, side, a = det.m_layer, det.m_side, det.m_stereo
    disk_m = det.is_disk[li]
    u_barrel = jnp.cos(a)[:, None] * e_rphi[li] - jnp.sin(a)[:, None] * e_z
    u_disk = jnp.where((side == 0)[:, None], e_rphi[li], e_r[li])
    u = jnp.where(disk_m[:, None], u_disk, u_barrel)                                       # (m, 3)
    # Measurements the track does not make: no row (a large sigma alone is not enough, as
    # rows of layers not crossed can be huge, e.g. disks near theta = 90 degrees).
    rows = jnp.where(reach[li][:, None], jnp.einsum("mj,mjp->mp", u, dx[li]), 0.0)         # (m, 5)
    sigma = jnp.where(reach[li], det.m_sigma, _NO_INFO_SIGMA)

    # Multiple scattering at every layer crossed.
    sin_t = jnp.sin(theta)
    p = pt / sin_t
    corr = jnp.where(det.is_disk, jnp.abs(jnp.cos(theta)), sin_t * jnp.cos(0.5 * kappa * s_safe))
    corr = jnp.where(reach, corr, 1.0)
    theta0 = jnp.where(reach, highland_theta0(p, det.x_over_x0 / corr, mass), 0.0)
    d_psi, d_th = jax.vmap(_kick_derivatives, in_axes=(0, 0, None, None, None, None))(
        xyz, s_safe, kappa, theta, 0.0, 0.0)                                               # (n, 5) each
    later = (s_safe[None, :] < s_safe[li][:, None]) & reach[None, :] & reach[li][:, None]
    lever = jnp.concatenate([jnp.where(later, rows @ d_psi.T, 0.0), jnp.where(later, rows @ d_th.T, 0.0)], axis=1)
    kick = jnp.concatenate([theta0 / sin_t, theta0])
    return rows, sigma, lever, kick


def measurement_covariance(det: Detector, pt, theta=jnp.pi / 2, mass=MUON_MASS):
    _, sigma, lever, kick = _geometry(det, pt, theta, mass)
    return jnp.diag(sigma**2) + jnp.einsum("ij,j,kj->ik", lever, kick**2, lever)


def track_covariance(det: Detector, pt, theta=jnp.pi / 2, mass=MUON_MASS):
    """5x5 covariance of (d0 [m], phi0 [rad], kappa [1/m], z0 [m], cot theta)."""
    rows, sigma, lever, kick = _geometry(det, pt, theta, mass)
    v = jnp.diag(sigma**2) + jnp.einsum("ij,j,kj->ik", lever, kick**2, lever)
    info = rows.T @ jnp.linalg.solve(v, rows) + jnp.diag(_PRIOR_INFO)
    return jnp.linalg.inv(info)


def resolutions(det: Detector, pt, theta=jnp.pi / 2, mass=MUON_MASS):
    """sigma_d0 [m], sigma_z0 [m], sigma_pT / pT, sigma_phi0 [rad], sigma_cot(theta)."""
    c = track_covariance(det, pt, theta, mass)
    kappa = 0.2998 * det.b_field / pt
    return jnp.array([jnp.sqrt(c[0, 0]), jnp.sqrt(c[3, 3]), jnp.sqrt(c[2, 2]) / jnp.abs(kappa),
                      jnp.sqrt(c[1, 1]), jnp.sqrt(c[4, 4])])


# Vectorised over arrays of (pT, theta) of the same shape.
resolutions_batch = jax.vmap(resolutions, in_axes=(None, 0, 0, None))

# Vectorised over arrays of (pT, theta, mass) of the same shape.
resolutions_batch_mass = jax.vmap(resolutions, in_axes=(None, 0, 0, 0))
