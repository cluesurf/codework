function positiveRatio(numerator : int, denominator : int) : int {
  assert denominator > 0 : "denominator must be positive"
  return numerator / denominator
}

print(positiveRatio(10, 2))
// Run with JVM assertions enabled (-ea) to fail on positiveRatio(10, 0).
