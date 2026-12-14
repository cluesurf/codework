#let positive-ratio(numerator, denominator) = {
  assert(denominator > 0, message: "denominator must be positive")
  numerator / denominator
}

#assert.eq(positive-ratio(10, 2), 5.0)
// Calling positive-ratio(10, 0) aborts compilation with an assertion failure.
