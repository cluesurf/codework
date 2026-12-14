let
  safeDivides =
    divisor: dividend:
    divisor != 0 && (dividend - (dividend / divisor) * divisor) == 0;
  shortCircuited = true || throw "right operand must not evaluate";
in
assert safeDivides 0 10 == false;
assert safeDivides 5 10 == true;
assert shortCircuited == true;
{
  inherit safeDivides shortCircuited;
}
