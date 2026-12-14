module first_class_functions {
  pure def addOne(x: int): int = x + 1
  pure def square(x: int): int = x * x

  pure def applyTwo(first: (int) => int, second: (int) => int, seed: int): int =
    second(first(seed))

  pure val result: int = applyTwo(addOne, square, 3)

  run firstClassTest = assert(result == 16)
}
