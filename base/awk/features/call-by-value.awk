function addTenLocally(amount) {
  amount = amount + 10
  return amount
}

BEGIN {
  price = 50
  updated = addTenLocally(price)
  print updated, price

  zeroPrice = 0
  print addTenLocally(zeroPrice), zeroPrice
}
