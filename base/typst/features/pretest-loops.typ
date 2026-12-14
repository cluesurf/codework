#let halvings(number) = {
  let steps = 0
  while number > 1 {
    number = calc.quo(number, 2)
    steps += 1
  }
  steps
}

#assert.eq(halvings(16), 4)
#assert.eq(halvings(1), 0)
