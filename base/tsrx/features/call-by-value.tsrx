export function addTenLocally(amount: number): number {
  amount = amount + 10
  return amount
}

const price = 50
const updated = addTenLocally(price)
console.log(updated, price)
console.log(addTenLocally(0), 0)
