method Halvings(start: int) returns (steps: int)
  requires start >= 1
  ensures start == 1 ==> steps == 0
{
  var n := start;
  steps := 0;
  while n > 1
    invariant n >= 1
    invariant start == 1 ==> steps == 0
    decreases n
  {
    n := n / 2;
    steps := steps + 1;
  }
}

method Main() {
  var four := Halvings(16);
  var zero := Halvings(1);
  assert zero == 0;
  print four, ", ", zero, "\n";
}
