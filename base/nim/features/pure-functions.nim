func squareSum(a, b: int): int =
  # `func` enforces `{.noSideEffect.}`: console I/O or global writes fail compilation.
  a * a + b * b

echo squareSum(3, 4)
