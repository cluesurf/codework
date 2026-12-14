module higher_order_functions {
  pure def applyTwice(fn: (int) => int, value: int): int =
    fn(fn(value))

  run higherOrderTest = {
    assert(applyTwice(x => x + 3, 4) == 10 and applyTwice(x => x * 2, 3) == 12)
  }
}
