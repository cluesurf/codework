// Typst math mode parses numeric juxtaposition (3x) as multiplication
#let linear-formula(x) = $ 3#x + 2 $
#let linear(x) = 3 * x + 2

$ "linear"(x) = 3x + 2 $

#assert.eq(linear(4), 14)
#assert.eq(linear(0), 2)
#linear-formula(4)
