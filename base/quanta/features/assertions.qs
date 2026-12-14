contract RatioCheck {
  fn positiveRatio(numerator: i64, denominator: i64) -> i64 {
    assert(denominator > 0);
    return numerator / denominator;
  }

  entry verify_ratio() {
    guard positiveRatio(20, 4) == 5;
    // positiveRatio(20, 0) aborts via failed assertion
  }
}
