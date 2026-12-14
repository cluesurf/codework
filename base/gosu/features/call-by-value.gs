function addTenLocally(amount : int) : int {
  amount = amount + 10
  return amount
}

var price = 50
var updated = addTenLocally(price)
print("returned=${updated}, price=${price}")
