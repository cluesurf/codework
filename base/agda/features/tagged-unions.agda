module TaggedUnions where

open import Data.Float using (Float; _*_)

data Shape : Set where
  circle : Float → Shape
  rect   : Float → Float → Shape

pi : Float
pi = 3.141592653589793

area : Shape → Float
area (circle radius)     = pi * radius * radius
area (rect width height) = width * height

circleArea : Float
circleArea = area (circle 2.0)

rectArea : Float
rectArea = area (rect 3.0 4.0)
