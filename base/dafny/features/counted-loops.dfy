method SumSquares(lo: int, hi: int) returns (total: int)
  requires lo <= hi
{
  total := 0;
  for i := lo to hi + 1 {
    total := total + i * i;
  }
}

method Main() {
  var five := SumSquares(1, 5);
  var three := SumSquares(1, 3);
  print five, ", ", three, "\n";
}
