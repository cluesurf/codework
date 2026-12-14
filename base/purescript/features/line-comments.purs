module LineComments (doubleValue, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

-- Returns twice the supplied integer.
doubleValue :: Int -> Int
doubleValue n = n * 2 -- multiplies the input by 2

main :: Effect Unit
main = do
  logShow (doubleValue 6)
  logShow (doubleValue (-3))
