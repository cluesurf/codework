module nested_functions {
  // Quint arithmetic is exact integer-only; isqrt computes the exact integer root.
  pure def hypotenuse(width: int, height: int): int = {
    def square(value: int): int = value * value
    val sumSquares = square(width) + square(height)
    0.to(width + height).fold(0, (acc, cand) =>
      if (cand * cand <= sumSquares) cand else acc
    )
  }

  run nestedFunctionsTest = {
    assert(hypotenuse(3, 4) == 5 and hypotenuse(5, 12) == 13)
  }
}
