functions {
  real surface(real x, real y) {
    return x * y + x * x;
  }
}

parameters {
  real x;
  real y;
}

model {
  // Reverse-mode AD computes the full gradient (df/dx, df/dy) = (y + 2x, x) in one sweep,
  // while Stan Math forward-mode (fvar) evaluates directional derivatives for Hessians and solvers.
  // At (3.0, 2.0): value = 15.0, JVP along (1, 0) = 8.0, VJP gradient = (8.0, 3.0).
  target += surface(x, y);
}

generated quantities {
  real evaluated = surface(3.0, 2.0); // 15.0
}
