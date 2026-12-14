module SumTypes (Shape(..), area, main) where

import Prelude

import Data.Number (pi)
import Effect (Effect)
import Effect.Console (logShow)

data Shape
  = Circle Number
  | Rectangle Number Number

area :: Shape -> Number
area (Circle radius) = pi * radius * radius
area (Rectangle width height) = width * height

main :: Effect Unit
main = do
  logShow (area (Circle 2.0))
  logShow (area (Rectangle 3.0 4.0))
