method AddTenLocally(amount: int) returns (updated: int)
  ensures updated == amount + 10
{
  var localAmount := amount;
  localAmount := localAmount + 10;
  updated := localAmount;
}

method Main() {
  var price := 50;
  var adjusted := AddTenLocally(price);
  assert adjusted == 60 && price == 50;
  print adjusted, ", ", price, "\n";
}
