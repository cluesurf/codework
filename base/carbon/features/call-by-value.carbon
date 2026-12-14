library "call_by_value";

fn AddTenLocally(var amount: i32) -> i32 {
  amount = amount + 10;
  return amount;
}

fn VerifyCallByValue() -> (i32, i32) {
  var price: i32 = 50;
  let returned_amount: i32 = AddTenLocally(price);
  return (returned_amount, price);
}
