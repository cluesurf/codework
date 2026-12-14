proc addTenLocally(amount: int): int =
  var copy = amount
  copy = copy + 10
  copy

var price = 50
let updated = addTenLocally(price)
echo updated, " ", price
