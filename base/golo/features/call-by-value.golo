module demo.CallByValue

function addTenLocally = |amount| {
  var local = amount
  local = local + 10
  return local
}

function main = |args| {
  let price = 50
  let returned = addTenLocally(price)
  println([returned, price])
}
