predicate InRange(score: int)
{
  0 < score <= 100
}

method Main() {
  assert InRange(50);
  assert !InRange(0);
  assert InRange(100);
  assert !InRange(101);
  print InRange(50), ", ", InRange(0), ", ", InRange(100), "\n";
}
