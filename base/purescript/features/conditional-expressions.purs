module ConditionalExpressions (classify, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

classify :: Int -> String
classify temp =
  let
    tier =
      if temp >= 30 then "hot"
      else if temp >= 15 then "mild"
      else "cold"
  in
    tier

main :: Effect Unit
main = do
  log (classify 32)
  log (classify 20)
  log (classify 5)
