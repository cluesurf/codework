fibonacci = ->
  [a, b] = [0, 1]
  loop
    yield a
    [a, b] = [b, a + b]

gen = fibonacci()
firstSix = (gen.next().value for _ in [1..6])
console.log firstSix
