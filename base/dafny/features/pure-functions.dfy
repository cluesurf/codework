function SquareSum(a: int, b: int): int
{
  // Console I/O (print) and heap mutation are statically rejected inside functions.
  a * a + b * b
}

method Main() {
  var value := SquareSum(3, 4);
  assert value == 25;
  print value, "\n";
}
