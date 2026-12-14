proc addTenLocally(in amount: int): int {
  amount = amount + 10;
  return amount;
}

var price = 50;
const adjusted = addTenLocally(price);

assert(adjusted == 60 && price == 50);
writeln("returned=", adjusted, " price=", price);
