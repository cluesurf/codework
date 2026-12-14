module NestedFunctions (hypotenuse, main) where

import Prelude

import Data.Number (sqrt)
import Effect (Effect)
import Effect.Console (logShow)

hypotenuse :: Number -> Number -> Number
hypotenuse width height = sqrt (square width + square height)
  where
  square :: Number -> Number
  square value = value * value

main :: Effect Unit
main = do
  logShow (hypotenuse 3.0 4.0)
  logShow (hypotenuse 5.0 12.0)
