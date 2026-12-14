#let sum-all(..values) = {
  values.pos().sum(default: 0)
}

#assert.eq(sum-all(1, 2, 3, 4), 10)
#assert.eq(sum-all(), 0)
