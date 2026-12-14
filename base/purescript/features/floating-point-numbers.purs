module FloatingPointNumbers (circleArea, posInfinity, notANumber, main) where

import Prelude

import Data.Number (isNaN, pi)
import Effect (Effect)
import Effect.Console (logShow)

circleArea :: Number -> Number
circleArea radius = pi * radius * radius

posInfinity :: Number
posInfinity = 1.0 / 0.0

notANumber :: Number
notANumber = 0.0 / 0.0

main :: Effect Unit
main = do
  logShow (circleArea 2.5)
  logShow posInfinity
  logShow (isNaN notANumber)
  logShow (notANumber /= notANumber)
