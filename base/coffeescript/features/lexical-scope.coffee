base = 10
addBase = (x) -> x + base

caller = (base = 100) ->
  addBase 5

console.log caller()
