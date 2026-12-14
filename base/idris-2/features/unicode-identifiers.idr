module UnicodeIdentifiers

circleArea : Double -> Double
circleArea radius =
  let π = 3.14159
      δ = radius * radius
  in π * δ

areaTwo : Double
areaTwo = circleArea 2.0

areaOne : Double
areaOne = circleArea 1.0
