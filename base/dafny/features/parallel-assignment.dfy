method Swap(first: int, second: int) returns (a: int, b: int)
  ensures a == second && b == first
{
  a, b := first, second;
  a, b := b, a;
}

method Main() {
  var a, b := Swap(1, 2);
  assert a == 2 && b == 1;
  print "(", a, ", ", b, ")\n";
}
