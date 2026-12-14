#let first-even(numbers) = {
  for value in numbers {
    if calc.rem(value, 2) == 0 {
      return value
    }
  }
  -1
}

#assert.eq(first-even((1, 3, 8, 10)), 8)
#assert.eq(first-even((1, 3, 5)), -1)
