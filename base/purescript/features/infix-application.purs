module InfixApplication (divides, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

divides :: Int -> Int -> Boolean
divides a b = mod b a == 0

main :: Effect Unit
main = do
  logShow (3 `divides` 12)
  logShow (5 `divides` 12)
