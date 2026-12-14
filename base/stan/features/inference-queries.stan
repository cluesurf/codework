// Exact marginalization over two fair coins a and b conditioned on (a || b).
generated quantities {
  real log_prior_joint = log(0.25);
  real lp_a_true = negative_infinity();
  real lp_a_false = negative_infinity();
  real log_normalizer;
  real prob_a_true;
  real prob_a_false;

  for (a in 0:1) {
    for (b in 0:1) {
      if (a || b) {
        if (a == 1) {
          lp_a_true = log_sum_exp(lp_a_true, log_prior_joint);
        } else {
          lp_a_false = log_sum_exp(lp_a_false, log_prior_joint);
        }
      }
    }
  }

  log_normalizer = log_sum_exp(lp_a_true, lp_a_false);
  prob_a_true = exp(lp_a_true - log_normalizer);   // 2/3
  prob_a_false = exp(lp_a_false - log_normalizer); // 1/3
}
