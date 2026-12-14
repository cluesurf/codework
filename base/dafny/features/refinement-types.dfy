type NonZero = x: int | x != 0 witness 1

function Divide(n: int, d: NonZero): int
{
  n / d
}

method Main() {
  var divisor: NonZero := 4;
  var quotient := Divide(20, divisor);
  assert quotient == 5;
  // Divide(20, 0) fails static verification of the NonZero refinement predicate.
  print quotient, "\n";
}
