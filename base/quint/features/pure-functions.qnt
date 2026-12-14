module pure_functions {
  var callCount: int

  // Pure definitions guarantee referential transparency and cannot update callCount.
  pure def squareSum(a: int, b: int): int = a * a + b * b

  action init = { callCount' = 0 }

  run pureFunctionTest = {
    init.then(assert(squareSum(3, 4) == 25 and callCount == 0))
  }
}
