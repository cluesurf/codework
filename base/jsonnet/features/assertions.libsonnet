local positiveRatio(numerator, denominator) =
  assert denominator > 0 : 'denominator must be positive';
  numerator / denominator;

{
  positiveRatio:: positiveRatio,
  validRatio: positiveRatio(10, 2),   // 5
  // positiveRatio(10, 0) aborts with: ASSERTION FAILED: denominator must be positive
}
