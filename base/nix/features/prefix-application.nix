let
  computeScaled =
    a: b: c:
    builtins.mul (builtins.add a b) c;
in
assert computeScaled 3 4 5 == 35;
assert computeScaled 2 6 3 == 24;
{
  inherit computeScaled;
  first = computeScaled 3 4 5;
  second = computeScaled 2 6 3;
}
