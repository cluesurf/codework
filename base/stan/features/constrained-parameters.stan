data {
  int<lower=1> n;
  array[n] real y;
}

parameters {
  // Stan transforms sigma via log and theta via logit with automatic Jacobian adjustments.
  real<lower=0> sigma;
  real<lower=0, upper=1> theta;
}

model {
  sigma ~ exponential(1.0);
  theta ~ beta(2.0, 2.0);
  y ~ normal(theta, sigma);
}
