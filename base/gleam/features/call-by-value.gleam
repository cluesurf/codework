pub fn add_ten_locally(amount: Int) -> Int {
  let amount = amount + 10
  amount
}

pub fn demo() -> #(Int, Int) {
  let price = 50
  let updated = add_ten_locally(price)
  #(updated, price)
}
