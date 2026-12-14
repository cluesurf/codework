export function positiveRatio(numerator: i32, denominator: i32): i32 {
  assert(denominator > 0, "denominator must be positive");
  return numerator / denominator;
}

assert(positiveRatio(10, 2) == 5);
// positiveRatio(10, 0) traps immediately with an assertion failure.
