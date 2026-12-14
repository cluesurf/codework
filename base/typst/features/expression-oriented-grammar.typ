#let parity(number) = {
  let label = if calc.rem(number, 2) == 0 {
    "even"
  } else {
    "odd"
  }
  label
}

#assert.eq(parity(4), "even")
#assert.eq(parity(7), "odd")
