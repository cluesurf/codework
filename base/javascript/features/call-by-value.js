function addTenLocally(amount) {
  amount = amount + 10
  return amount
}

let price = 50
const updated = addTenLocally(price)
console.log(updated, price)
