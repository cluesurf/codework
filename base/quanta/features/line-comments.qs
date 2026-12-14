contract MathHelpers {
  // Doubles the supplied integer without mutating contract state.
  fn doubleValue(n: i64) -> i64 {
    return 2 * n; // Multiply input by 2
  }

  entry verify_double() {
    let result: i64 = doubleValue(21);
    guard result == 42;
  }
}
