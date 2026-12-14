#let circle-area(radius) = {
  let π = 3.14159
  let δ = radius * radius
  π * δ
}

#assert.eq(calc.round(circle-area(2), digits: 5), 12.56636)
#assert.eq(calc.round(circle-area(1), digits: 5), 3.14159)
