method PositiveRatio(numerator: int, denominator: int) returns (quotient: int)
  requires denominator > 0
  ensures quotient == numerator / denominator
{
  assert denominator > 0;
  quotient := numerator / denominator;
}

method CheckedPositiveRatio(numerator: int, denominator: int) returns (quotient: int)
{
  expect denominator > 0, "denominator must be positive";
  quotient := numerator / denominator;
}

method Main() {
  var ratio := PositiveRatio(10, 2);
  assert ratio == 5;
  print ratio, "\n";
}
