contract Pricing {
  fn lineTotal(unitPrice: i64, quantity: i64) -> i64 {
    return unitPrice * quantity;
  }

  entry verify_total() {
    let total: i64 = lineTotal(15, 3);
    guard total == 45;
    // lineTotal("15", 3) is rejected at compile time
    emit TotalChecked(total);
  }

  event TotalChecked(total: i64);
}
