import std/math

proc circleArea(radius: float64): float64 =
  PI * radius * radius

let zero = 0.0
let posInf = 1.0 / zero
let notANumber = zero / zero

echo circleArea(2.5)
echo posInf
echo isNaN(notANumber)
echo notANumber != notANumber
