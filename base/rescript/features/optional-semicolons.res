let sumPair = (a: int, b: int): int => {
  let left = a + 1
  let right = b + 1
  left + right
}

assert(sumPair(3, 4) == 9)
assert(sumPair(0, 0) == 2)
Console.log((sumPair(3, 4), sumPair(0, 0)))
