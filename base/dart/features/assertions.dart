double positiveRatio(double numerator, double denominator) {
  assert(denominator > 0, 'denominator must be positive');
  return numerator / denominator;
}

void main() {
  // Run with `dart --enable-asserts` to enforce assert checks.
  print(positiveRatio(10, 2));
}
