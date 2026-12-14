module FloatingPointNumbers where

open import Data.Bool using (Bool)
open import Data.Float using (Float; _*_; _÷_; isNaN)

circleArea : Float → Float
circleArea radius = 3.141592653589793 * radius * radius

sampleArea : Float
sampleArea = circleArea 2.5

positiveInfinity : Float
positiveInfinity = 1.0 ÷ 0.0

notANumber : Float
notANumber = 0.0 ÷ 0.0

nanDetected : Bool
nanDetected = isNaN notANumber
