module demo.ShortCircuitLogic

let counter = array[0]

function safeDivides = |divisor, dividend| -> divisor != 0 and (dividend % divisor == 0)

function probeSideEffect = || {
  counter: set(0, counter: get(0) + 1)
  return true
}

function main = |args| {
  let divOk = safeDivides(0, 10)
  let orOk = true or probeSideEffect()
  println([divOk, orOk, counter: get(0)])
}
