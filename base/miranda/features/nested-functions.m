|| Local helper functions in a where clause stay scoped to the enclosing function
hypotenuse :: num -> num -> num
hypotenuse width height = sqrt (square width + square height)
  where
    square value = value * value

result :: num
result = hypotenuse 3 4
