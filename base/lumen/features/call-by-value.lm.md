cell addTenLocally(amount: Int) -> Int
  let mut local = amount
  local = local + 10
  return local
end

cell main() -> (Int, Int)
  let price = 50
  let updated = addTenLocally(price)
  return (updated, price)
end
