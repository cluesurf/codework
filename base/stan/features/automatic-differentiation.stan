functions {
  real cubic_objective(real x) {
    return x ^ 3 + 2.0 * x;
  }
}

parameters {
  real x;
}

model {
  // Stan compiles parameters to reverse-mode autodiff variables (stan::math::var),
  // computing the exact gradient f'(x) = 3 * x^2 + 2 automatically (f'(3) = 29).
  target += cubic_objective(x);
}

generated quantities {
  real value_at_three = cubic_objective(3.0); // 33.0
}
