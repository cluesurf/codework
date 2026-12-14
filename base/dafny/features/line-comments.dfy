// Compute twice the supplied integer without modifying state.
function DoubleValue(n: int): int
{
  2 * n // multiply the input by 2
}

method Main() {
  assert DoubleValue(6) == 12;
  assert DoubleValue(-3) == -6;
  print DoubleValue(6), ", ", DoubleValue(-3), "\n";
}
