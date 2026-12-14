#let second-value(pair) = {
  let (_, second) = pair
  second
}

#assert.eq(second-value((10, 42)), 42)
#assert.eq(second-value(("skip", "keep")), "keep")
