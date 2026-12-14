#let sum-positive(items) = {
  let total = 0
  for item in items {
    if item < 0 {
      continue
    }
    total += item
  }
  total
}

#assert.eq(sum-positive((3, -1, 4, -2, 5)), 12)
#assert.eq(sum-positive((-5, -1)), 0)
