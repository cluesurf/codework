#let read-at(numbers, index) = {
  numbers.at(index)
}

#let numbers = (10, 20, 30)

#assert.eq(read-at(numbers, 2), 30)
#assert.eq(numbers.at(5, default: none), none)
// Calling read-at(numbers, 5) halts with an index-out-of-bounds error.
