function SumSeq(xs: seq<int>): int
  decreases |xs|
{
  if |xs| == 0 then 0
  else xs[0] + SumSeq(xs[1..])
}

method Main() {
  var items := [10, 20, 30, 40, 50];
  var middle := items[1..4];
  var total := SumSeq(middle);
  assert middle == [20, 30, 40] && total == 90;
  print total, "\n";
}
