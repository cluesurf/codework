#let apply-twice(transform, value) = {
  transform(transform(value))
}

#assert.eq(apply-twice(x => x + 3, 4), 10)
#assert.eq(apply-twice(x => x * 2, 3), 12)
