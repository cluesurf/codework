# Nix functions are referentially transparent with no mutable state or console I/O.
let
  squareSum = a: b: a * a + b * b;
in
assert squareSum 3 4 == 25;
assert squareSum 3 4 == squareSum 3 4;
{
  inherit squareSum;
  result = squareSum 3 4;
}
