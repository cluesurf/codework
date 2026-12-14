#let total-chars(words) = {
  let total = 0
  for word in words {
    total += word.len()
  }
  total
}

#assert.eq(total-chars(("ant", "bear", "cat")), 10)
#assert.eq(total-chars(()), 0)
