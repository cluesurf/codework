base = 10
add_base = (x) -> x + base

caller = ->
  local base
  base = 100
  add_base 5

print caller!
