function SafeDiv(a: int, b: int): int
  requires b != 0
{
  a / b
}

method DivideIfNonZero(a: int, b: int) returns (ok: bool, quotient: int)
{
  if b != 0 {
    return true, SafeDiv(a, b);
  }
  // Calling SafeDiv(a, 0) without a guard fails static precondition verification.
  return false, 0;
}

method Main() {
  var ok, q := DivideIfNonZero(10, 2);
  assert ok && q == 5;
  print q, "\n";
}
