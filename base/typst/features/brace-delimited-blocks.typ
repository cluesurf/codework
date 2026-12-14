#let clamp(value, low, high) = {
  if value < low {
    low
  } else if value > high {
    high
  } else {
    value
  }
}

#assert.eq(clamp(15, 0, 10), 10)
#assert.eq(clamp(-3, 0, 10), 0)
#assert.eq(clamp(7, 0, 10), 7)
