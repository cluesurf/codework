sumAll = (values...) ->
  total = 0
  total += v for v in values
  total

console.log sumAll 1, 2, 3, 4
