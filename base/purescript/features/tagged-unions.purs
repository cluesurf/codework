module TaggedUnions (Shape(..), area, main) where

import Prelude

import Data.Number (pi)
import Effect (Effect)
import Effect.Console (logShow)

data Shape
  = Circle Number
  | Rect Number Number

area :: Shape -> Number
area shape = case shape of
  Circle radius -> pi * radius * radius
  Rect width height -> width * height

main :: Effect Unit
main = do
  logShow (area (Circle 2.0))
  logShow (area (Rect 3.0 4.0))
