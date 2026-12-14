let addTenLocally = fun(amount: Int) -> Int do
  amount = amount + 10
  return(amount)
end

let price = 50
let updated = addTenLocally(price)
print([updated, price])
