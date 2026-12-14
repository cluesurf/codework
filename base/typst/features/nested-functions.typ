#let hypotenuse(width, height) = {
  let square(value) = value * value
  calc.sqrt(square(width) + square(height))
}

#assert.eq(hypotenuse(3.0, 4.0), 5.0)
#assert.eq(hypotenuse(5.0, 12.0), 13.0)
