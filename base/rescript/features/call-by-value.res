let addTenLocally = (amount: int): int => {
  let local = ref(amount)
  local := local.contents + 10
  local.contents
}

let price = 50
let raised = addTenLocally(price)
let fromZero = addTenLocally(0)

assert(raised == 60 && price == 50)
assert(fromZero == 10)
Console.log((raised, price))
