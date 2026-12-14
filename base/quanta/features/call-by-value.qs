contract ValuePassing {
  fn addTenLocally(mut amount: i64) -> i64 {
    amount = amount + 10;
    return amount;
  }

  entry verify_call_by_value() {
    let price: i64 = 50;
    let updated: i64 = addTenLocally(price);
    guard updated == 60;
    guard price == 50;
  }
}
