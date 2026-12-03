"""Fast, differentiable analytic resolution model (JAX). Optional: needs `jax` and `optax`
(requirements-fast.txt); nothing in detopt imports it."""
from .model import (Tracker, simple_tracker, design_matrix, measurement_covariance, track_covariance,
                    resolutions, resolutions_vs_pt, highland_theta0)
from .design import radii_from_params, params_from_radii, make_objective, optimise, optimise_multistart
