import math


def transform_parameters(raw_sigma: float, raw_theta: float) -> tuple[float, float, float]:
    # Log transform maps R -> (0, +inf); logit transform maps R -> (0, 1).
    sigma = math.exp(raw_sigma)
    theta = 1.0 / (1.0 + math.exp(-raw_theta))
    log_jacobian = raw_sigma + math.log(theta) + math.log(1.0 - theta)
    return (sigma, theta, log_jacobian)


for raw_sigma, raw_theta in ((-2.5, -1.5), (0.0, 0.0), (1.8, 2.2)):
    sigma, theta, log_jacobian = transform_parameters(raw_sigma, raw_theta)
    assert sigma > 0.0 and 0.0 < theta < 1.0
    print(f"sigma={sigma:.4f} theta={theta:.4f} log_det_j={log_jacobian:.4f}")
