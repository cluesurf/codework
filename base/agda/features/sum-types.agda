module SumTypes where

open import Data.Float using (Float; _*_)

data Shape : Set where
  circle    : Float → Shape
  rectangle : Float → Float → Shape

pi : Float
pi = 3.141592653589793

area : Shape → Float
area (circle r)      = pi * r * r
area (rectangle w h) = w * h
