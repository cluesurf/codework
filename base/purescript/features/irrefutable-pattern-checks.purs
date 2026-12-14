module IrrefutablePatternChecks (addPair, main) where

import Prelude

import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (logShow)

addPair :: Tuple Int Int -> Int
addPair pair =
  let
    -- Total pattern: Tuple has one constructor, so this always succeeds.
    Tuple x y = pair
    -- Refutable binding `Just v = maybeVal` fails without Partial.
  in
    x + y

main :: Effect Unit
main = logShow (addPair (Tuple 2 5))
