module [hypotenuse]

hypotenuse : F64, F64 -> F64
hypotenuse = |width, height|
    square = |value| value * value
    Num.sqrt(square(width) + square(height))

expect hypotenuse(3.0, 4.0) == 5.0
expect hypotenuse(5.0, 12.0) == 13.0
