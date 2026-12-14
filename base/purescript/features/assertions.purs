module Assertions (positiveRatio, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)
import Test.Assert (assert')

positiveRatio :: Int -> Int -> Effect Int
positiveRatio numerator denominator = do
  assert' "denominator must be positive" (denominator > 0)
  pure (div numerator denominator)

main :: Effect Unit
main = do
  ratio <- positiveRatio 10 2
  logShow ratio
