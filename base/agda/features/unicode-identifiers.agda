module UnicodeIdentifiers where

open import Data.Float using (Float; _*_)

π : Float
π = 3.14159

circleArea : Float → Float
circleArea radius =
  let δ = radius * radius
  in π * δ

areaTwo : Float
areaTwo = circleArea 2.0

areaOne : Float
areaOne = circleArea 1.0
