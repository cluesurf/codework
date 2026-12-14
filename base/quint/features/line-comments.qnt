module line_comments {
  // Multiply an integer input by two.
  pure def doubleValue(n: int): int =
    2 * n // scale input by factor of 2

  run doubleValueTest = {
    assert(doubleValue(6) == 12 and doubleValue(-3) == -6)
  }
}
