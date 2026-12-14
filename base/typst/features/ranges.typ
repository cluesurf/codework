#let sum-even-range(start, end, step) = {
  range(start, end + 1, step: step).sum()
}

#assert.eq(sum-even-range(2, 10, 2), 30)
