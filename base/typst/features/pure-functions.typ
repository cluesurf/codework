// Every Typst function is pure: outer mutation and ambient I/O are forbidden.
#let square-sum(first, second) = {
  first * first + second * second
}

#assert.eq(square-sum(3, 4), 25)
#assert.eq(square-sum(3, 4), square-sum(3, 4))
