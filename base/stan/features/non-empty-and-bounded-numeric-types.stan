functions {
  int scale_score(int percentage) {
    if (percentage < 0 || percentage > 100) {
      reject("Percentage must lie in [0, 100], got ", percentage);
    }
    return percentage;
  }
}

data {
  // Bounded integer subtype enforced automatically by Stan at data load time.
  int<lower=0, upper=100> percentage;
}

generated quantities {
  int<lower=0, upper=100> scaled = scale_score(percentage);
}
