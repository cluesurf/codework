fn addTenLocally(mut amount: i32) -> i32 {
  amount = amount + 10;
  return amount;
}

fn main() -> i32 {
  let price: i32 = 50;
  let updated: i32 = addTenLocally(price);
  // updated is 60 while price remains 50
  return updated - price;
}
