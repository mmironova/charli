"""Design parametrisation, objective and gradient-based optimiser."""
from __future__ import annotations

import jax
import jax.numpy as jnp
import optax

from .model import Tracker, resolutions_vs_pt


def radii_from_params(z, r_min, r_max, min_gap):
    """Map unconstrained z (n_layers + 1,) to ordered radii in [r_min, r_max].

    Layers stay ordered and at least `min_gap` apart, so the optimiser cannot
    produce an unphysical layout. The first layer may sit exactly at r_min.
    """
    n = z.shape[0] - 1
    free = r_max - r_min - (n - 1) * min_gap
    frac = jnp.cumsum(jax.nn.softmax(z))[:-1]
    return r_min + jnp.arange(n) * min_gap + free * frac


def params_from_radii(radii, r_min, r_max, min_gap):
    """Inverse of radii_from_params (up to an additive constant in z)."""
    n = radii.shape[0]
    free = r_max - r_min - (n - 1) * min_gap
    frac = (radii - r_min - jnp.arange(n) * min_gap) / free
    gaps = jnp.diff(jnp.concatenate([jnp.zeros(1), frac, jnp.ones(1)]))
    return jnp.log(jnp.clip(gaps, 1e-9, None))


def make_objective(template: Tracker, pts, r_min=None, r_max=None, min_gap=None, w_d0=0.5,
                   theta=jnp.pi / 2, radii_fn=None):
    """Objective = weighted mean of log sigma_d0 and log sigma_pT/pT over `pts`.

    Logs make the objective scale-free: a 10% gain counts the same at every
    momentum and for either quantity. w_d0 in [0, 1] sets the trade-off, and
    scanning it traces the Pareto front. Pass `radii_fn` (z -> radii) to use a
    custom parametrisation, e.g. separate vertex and outer-tracker regions.
    """
    if radii_fn is None:
        radii_fn = lambda z: radii_from_params(z, r_min, r_max, min_gap)

    def objective(z):
        trk = template._replace(radii=radii_fn(z))
        s_d0, s_pt = resolutions_vs_pt(trk, pts, theta)
        return w_d0 * jnp.mean(jnp.log(s_d0)) + (1.0 - w_d0) * jnp.mean(jnp.log(s_pt))

    return objective


def optimise_multistart(objective, z0_batch, steps=3000, lr=0.02):
    """Run Adam from many starting points in parallel (one vmapped, jitted loop).

    The landscape has local minima (layers that start on the wrong side of a
    ridge end up in the wrong cluster), so a single start is not reliable.
    Returns (best z, best loss, all final losses). On a GPU the batch runs in
    parallel at almost no extra cost.
    """
    opt = optax.adam(lr)
    grad = jax.grad(objective)

    def run(z0):
        def body(carry, _):
            z, state = carry
            updates, state = opt.update(grad(z), state)
            return (optax.apply_updates(z, updates), state), None

        (z, _), _ = jax.lax.scan(body, (z0, opt.init(z0)), None, length=steps)
        return z, objective(z)

    zs, losses = jax.jit(jax.vmap(run))(z0_batch)
    best = jnp.nanargmin(losses)
    return zs[best], losses[best], losses


def optimise(objective, z0, steps=3000, lr=0.02):
    """Adam on the unconstrained parameters. Returns (z, loss history)."""
    opt = optax.adam(lr)
    state = opt.init(z0)
    value_and_grad = jax.jit(jax.value_and_grad(objective))

    @jax.jit
    def step(z, state):
        loss, g = value_and_grad(z)
        updates, state = opt.update(g, state)
        return optax.apply_updates(z, updates), state, loss

    z, history = z0, []
    for _ in range(steps):
        z, state, loss = step(z, state)
        history.append(float(loss))
    return z, history
