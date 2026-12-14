#let tail-pair(items) = {
  (items.at(-1), items.at(-2))
}

#assert.eq(tail-pair((10, 20, 30, 40, 50)), (50, 40))
