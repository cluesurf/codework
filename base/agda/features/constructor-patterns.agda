module ConstructorPatterns where

open import Data.Float using (Float; _*_)

data Shape : Set where
  circle : Float → Shape
  rect   : Float → Float → Shape

area : Shape → Float
area (circle r) = 3.141592653589793 * r * r
area (rect w h) = w * h

rectSample : Float
rectSample = area (rect 3.0 4.0)

circleSample : Float
circleSample = area (circle 2.0)
