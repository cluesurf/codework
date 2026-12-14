|| The built-in dot operator composes two functions right to left
increment :: num -> num
increment x = x + 1

square :: num -> num
square x = x * x

inc_then_square :: num -> num
inc_then_square = square . increment

result :: num
result = inc_then_square 4
