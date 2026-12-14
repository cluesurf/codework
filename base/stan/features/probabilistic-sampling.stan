data {
  int<lower=0, upper=1> heads;
}

model {
  // Registers Bernoulli(0.5) log probability mass log(0.5) on target.
  heads ~ bernoulli(0.5);
}

generated quantities {
  int sampled_heads = bernoulli_rng(0.5);
  real log_prob = bernoulli_lpmf(sampled_heads | 0.5); // log(0.5)
}
