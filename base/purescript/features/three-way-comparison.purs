module ThreeWayComparison (main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

main :: Effect Unit
main = do
  logShow (compare 3 7)
  logShow (compare 5 5)
  logShow (compare 9 2)
