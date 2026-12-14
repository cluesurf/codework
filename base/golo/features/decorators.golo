module demo.Decorators

let history = list[]

function traceCalls = |fn| -> |x| {
  history: add(x)
  return fn(x)
}

@traceCalls
function triple = |x| -> x * 3

function main = |args| {
  println([triple(4), triple(7), history])
}
