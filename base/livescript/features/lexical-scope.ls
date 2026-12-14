base = 10
add-base = (x) -> x + base

caller = ->
  base = 100
  add-base 5

console.log caller!
