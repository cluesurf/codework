let
  # Doubles an integer by multiplying it by two.
  doubleValue =
    n:
    2 * n; # multiply input by 2
in
assert doubleValue 6 == 12;
assert doubleValue (-3) == (-6);
{
  inherit doubleValue;
  positive = doubleValue 6;
  negative = doubleValue (-3);
}
