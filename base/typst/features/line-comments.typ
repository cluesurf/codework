// Doubles the input integer using standard multiplication.
#let double-value(number) = {
  2 * number // multiply by 2 and return
}

#assert.eq(double-value(6), 12)
#assert.eq(double-value(-3), -6)
