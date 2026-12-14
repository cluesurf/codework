module UnicodeIdentifiers (circleArea, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

circleArea :: Number -> Number
circleArea radius =
  let
    π = 3.14159
    δ = radius * radius
  in
    π * δ

main :: Effect Unit
main = do
  logShow (circleArea 2.0)
  logShow (circleArea 1.0)
