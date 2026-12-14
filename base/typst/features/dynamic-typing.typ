#let dynamic-sequence() = {
  let slot = 10
  let numeric-sum = slot + 5
  slot = "ten"
  let text-length = slot.len()
  (numeric-sum, text-length)
}

#assert.eq(dynamic-sequence(), (15, 3))
