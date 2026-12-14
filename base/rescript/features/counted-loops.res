let sumSquares = (start: int, stop: int): int => {
  let total = ref(0)
  for i in start to stop {
    total := total.contents + i * i
  }
  total.contents
}

assert(sumSquares(1, 5) == 55)
assert(sumSquares(1, 3) == 14)
Console.log((sumSquares(1, 5), sumSquares(1, 3)))
