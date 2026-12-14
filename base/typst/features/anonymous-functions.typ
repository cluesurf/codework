#let make-adder(step) = value => value + step

#let add-five = make-adder(5)
#let add-ten = make-adder(10)

#assert.eq(add-five(7), 12)
#assert.eq(add-ten(3), 13)
