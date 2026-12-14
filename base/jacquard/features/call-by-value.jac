addTenLocally : (Int) ->{} Int
addTenLocally(amount) = {
  let amount = amount + 10
  amount
}

demo() = {
  let price = 50
  let raised = addTenLocally(price)
  (raised, price)
}
