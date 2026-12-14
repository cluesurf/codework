parity = (n) ->
  label = if n % 2 == 0
    "even"
  else
    "odd"
  label

print parity(4), parity(7)
