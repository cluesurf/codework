let
  positiveRatio =
    numerator: denominator:
    assert denominator > 0;
    numerator / denominator;
  failed = builtins.tryEval (positiveRatio 10 0);
in
assert positiveRatio 10 2 == 5;
assert !failed.success;
{
  inherit positiveRatio;
  valid = positiveRatio 10 2;
  zeroRejected = !failed.success;
}
