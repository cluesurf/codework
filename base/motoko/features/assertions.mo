func positiveRatio(numerator : Int, denominator : Int) : Int {
  assert (denominator > 0);
  numerator / denominator
};

assert (positiveRatio(10, 2) == 5);
// positiveRatio(10, 0) traps at runtime with an assertion failure.
