module TypeInference (sumDoubled, main) where

import Prelude

import Data.Foldable (sum)
import Effect (Effect)
import Effect.Console (logShow)

sumDoubled =
  let
    numbers = [ 1, 2, 3 ]
    doubled = map (_ * 2) numbers
    total = sum doubled
  in
    total

main :: Effect Unit
main = logShow sumDoubled
