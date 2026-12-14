method SumUpTo(n: nat) returns (total: int)
  ensures total == n * (n - 1) / 2
{
  var i := 0;
  total := 0;
  while i < n
    invariant 0 <= i <= n
    invariant total == i * (i - 1) / 2
    decreases n - i
  {
    total := total + i;
    i := i + 1;
  }
}

method Main() {
  var total := SumUpTo(5);
  assert total == 10;
  print total, "\n";
}
