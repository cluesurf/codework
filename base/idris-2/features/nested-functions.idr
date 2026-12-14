module NestedFunctions

hypotenuse : Double -> Double -> Double
hypotenuse width height = sqrt (square width + square height)
  where
    square : Double -> Double
    square value = value * value

triangleOne : Double
triangleOne = hypotenuse 3.0 4.0

triangleTwo : Double
triangleTwo = hypotenuse 5.0 12.0
