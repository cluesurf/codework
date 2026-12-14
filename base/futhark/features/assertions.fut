def positive_ratio (numerator: i64) (denominator: i64) : i64 =
  assert (denominator > 0) (numerator / denominator)

entry main : i64 =
  -- Calling `positive_ratio 10 0` aborts at runtime with an assertion failure.
  positive_ratio 10 2
