predicate SafeDivides(divisor: int, dividend: int)
{
  divisor != 0 && (dividend % divisor == 0)
}

predicate ReciprocalIsOne(divisor: int)
  requires divisor != 0
{
  1 / divisor == 1
}

method Main() {
  var guardedAnd := SafeDivides(0, 10);
  // Short-circuit || skips ReciprocalIsOne(0), satisfying its precondition statically.
  var guardedOr := true || ReciprocalIsOne(0);
  assert !guardedAnd && guardedOr;
  print guardedAnd, ", ", guardedOr, "\n";
}
