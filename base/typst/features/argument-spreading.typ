#let sum-three(first, second, third) = first + second + third

#let numbers = (4, 5, 6)
#let mixed = (10, -3, 2)

#assert.eq(sum-three(..numbers), 15)
#assert.eq(sum-three(..mixed), 9)
