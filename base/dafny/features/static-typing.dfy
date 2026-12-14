function LineTotal(unitPrice: int, quantity: int): int
{
  unitPrice * quantity
}

method Main() {
  var total: int := LineTotal(15, 3);
  assert total == 45;
  // Passing non-integer arguments to LineTotal is rejected at compile time.
  print total, "\n";
}
