module DistinctWrappers (Celsius(..), Fahrenheit(..), isBoiling, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

newtype Celsius = Celsius Number
newtype Fahrenheit = Fahrenheit Number

isBoiling :: Celsius -> Boolean
isBoiling (Celsius temp) = temp >= 100.0

-- Passing 100.0 or Fahrenheit 100.0 to isBoiling fails at compile time.
main :: Effect Unit
main = logShow (isBoiling (Celsius 100.0))
