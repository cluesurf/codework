module boolean_values {
  pure val isReady: bool = true
  pure val hasError: bool = false

  pure val canStart: bool = isReady and not(hasError)
  pure val failed: bool = not(isReady) or hasError
  pure val comparison: bool = false or (3 > 5)

  // Passing an int such as 1 where bool is expected is a static type error.
  run booleanTest = assert(canStart and not(failed) and not(comparison))
}
