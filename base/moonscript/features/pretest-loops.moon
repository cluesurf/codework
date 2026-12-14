halvings = (n) ->
  steps = 0
  while n > 1
    n = math.floor n / 2
    steps += 1
  steps

print halvings(1), halvings(16)
