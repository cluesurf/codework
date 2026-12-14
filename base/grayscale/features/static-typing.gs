fn lineTotal(unitPrice: i32, quantity: i32) -> i32 {
  return unitPrice * quantity;
}

fn main() -> i32 {
  // Passing mismatched types like lineTotal("15", 3) fails compile-time checking.
  return lineTotal(15, 3);
}
