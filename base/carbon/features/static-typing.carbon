library "static_typing";

fn LineTotal(unit_price: i32, quantity: i32) -> i32 {
  return unit_price * quantity;
}

fn VerifyStaticTyping() -> i32 {
  // Passing a String such as LineTotal("15", 3) is rejected at compile time.
  return LineTotal(15, 3);
}
