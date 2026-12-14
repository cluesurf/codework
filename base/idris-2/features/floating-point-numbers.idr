module FloatingPointNumbers

circleArea : Double -> Double
circleArea radius = 3.141592653589793 * radius * radius

sampleArea : Double
sampleArea = circleArea 2.5

positiveInfinity : Double
positiveInfinity = 1.0 / 0.0

notANumber : Double
notANumber = 0.0 / 0.0

isNaNCheck : Bool
isNaNCheck = notANumber /= notANumber
