module anonymous_functions {
  pure def applyAdder(step: int, value: int): int = {
    val adder = x => x + step
    adder(value)
  }

  pure def mapWithStep(xs: List[int], step: int): List[int] =
    xs.foldl([], (acc, n) => acc.append((x => x + step)(n)))

  run anonymousFunctionsTest = {
    assert(applyAdder(5, 7) == 12 and applyAdder(10, 3) == 13)
  }
}
