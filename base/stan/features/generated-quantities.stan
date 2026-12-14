data {
  int<lower=1> n;
  int<lower=0, upper=n> heads;
}

parameters {
  real<lower=0, upper=1> theta;
}

model {
  theta ~ beta(1.0, 1.0);
  heads ~ binomial(n, theta);
}

generated quantities {
  int predicted_heads = binomial_rng(10, theta);
  real delta = theta - 0.5;
}
