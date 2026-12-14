def add_ten_locally (amount: i64) : i64 =
  let amount = amount + 10
  in amount

entry main : ((i64, i64), (i64, i64)) =
  let price = 50i64
  let updated = add_ten_locally price
  let zero_price = 0i64
  let updated_zero = add_ten_locally zero_price
  in ((updated, price), (updated_zero, zero_price))
