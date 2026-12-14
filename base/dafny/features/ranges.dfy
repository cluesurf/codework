method SumEvenRange(start: int, stop: int, step: int) returns (total: int)
  requires step > 0 && start <= stop
{
  var count := (stop - start) / step + 1;
  var values := seq(count, i => start + i * step);
  total := 0;
  for i := 0 to |values| {
    total := total + values[i];
  }
}

method Main() {
  var sum := SumEvenRange(2, 10, 2);
  print sum, "\n";
}
