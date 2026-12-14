method DivMod(dividend: int, divisor: int) returns (quotient: int, remainder: int)
  requires divisor > 0
  ensures quotient == dividend / divisor && remainder == dividend % divisor
{
  quotient := dividend / divisor;
  remainder := dividend % divisor;
}

method Main() {
  var q, r := DivMod(17, 5);
  assert q == 3 && r == 2;
  print "(", q, ", ", r, ")\n";
}
