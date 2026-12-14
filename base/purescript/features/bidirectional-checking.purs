module BidirectionalChecking (applyToTen, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

applyToTen :: (Int -> Int) -> Int
applyToTen fn = fn 10

main :: Effect Unit
main = do
  -- Parameter x is checked inward against Int; result synthesizes as Int.
  logShow (applyToTen (\x -> x + 1))
  logShow (applyToTen (\x -> x * 2))
