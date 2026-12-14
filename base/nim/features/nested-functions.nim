import std/math

proc hypotenuse(width, height: float): float =
  proc square(value: float): float =
    value * value
  sqrt(square(width) + square(height))

echo hypotenuse(3.0, 4.0)
echo hypotenuse(5.0, 12.0)
