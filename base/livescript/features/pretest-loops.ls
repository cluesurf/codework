halvings = (n) ->
  steps = 0
  while n > 1
    n = Math.floor n / 2
    steps += 1
  steps

console.log halvings(1), halvings(16)
