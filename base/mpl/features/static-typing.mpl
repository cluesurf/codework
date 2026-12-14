fn lineTotal(unitPrice: Int, quantity: Int) -> Int {
  return unitPrice * quantity;
}

let invoice: Int = lineTotal(15, 3); // 45
// lineTotal("15", 3); // rejected statically: expected Int, found String
