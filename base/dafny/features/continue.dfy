method SumPositive(items: seq<int>) returns (total: int)
{
  total := 0;
  for i := 0 to |items| {
    if items[i] < 0 {
      continue;
    }
    total := total + items[i];
  }
}

method Main() {
  var a := SumPositive([3, -1, 4, -2, 5]);
  var b := SumPositive([-5, -1]);
  print a, ", ", b, "\n";
}
