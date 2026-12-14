fn addTenLocally(mut amount: Int) -> Int {
  amount = amount + 10;
  return amount;
}

let price: Int = 50;
let updated: Int = addTenLocally(price);
// updated == 60, price == 50
