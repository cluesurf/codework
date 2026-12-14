#let manhattan((x: x, y: y)) = {
  calc.abs(x) + calc.abs(y)
}

#assert.eq(manhattan((x: -3, y: 4)), 7)
#assert.eq(manhattan((x: 0, y: 5)), 5)
