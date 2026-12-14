#let safe-divides(divisor, dividend) = {
  divisor != 0 and calc.rem(dividend, divisor) == 0
}

#let unreachable-probe() = panic("right operand must not evaluate")

#let zero-check = safe-divides(0, 10)
#let skipped-or = true or unreachable-probe()

#assert.eq(zero-check, false)
#assert.eq(safe-divides(5, 10), true)
#assert.eq(skipped-or, true)
