module ConstructorPatterns (Shape(..), area, main) where

import Prelude

import Data.Number (pi)
import Effect (Effect)
import Effect.Console (logShow)

data Shape
  = Circle Number
  | Rect Number Number

area :: Shape -> Number
area (Circle r) = pi * r * r
area (Rect w h) = w * h

main :: Effect Unit
main = do
  logShow (area (Rect 3.0 4.0))
  logShow (area (Circle 2.0))
