module NestedFunctions where

open import Data.Float using (Float; _+_; _*_; sqrt)

hypotenuse : Float → Float → Float
hypotenuse width height = sqrt (square width + square height)
  where
    square : Float → Float
    square value = value * value

sample34 : Float
sample34 = hypotenuse 3.0 4.0

sample512 : Float
sample512 = hypotenuse 5.0 12.0
