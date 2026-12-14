data {
  real y; // Observed value, e.g. 2.0
}

parameters {
  real mu;
}

model {
  target += normal_lpdf(mu | 0.0, 1.0);
  target += normal_lpdf(y | mu, 1.0);
}
