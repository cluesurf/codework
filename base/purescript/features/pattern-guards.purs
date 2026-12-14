module PatternGuards (comparePair, main) where

import Prelude

import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (log)

comparePair :: Tuple Int Int -> String
comparePair pair = case pair of
  Tuple x y
    | x == y -> "equal"
    | x > y -> "greater"
    | otherwise -> "less"

main :: Effect Unit
main = do
  log (comparePair (Tuple 3 3))
  log (comparePair (Tuple 5 2))
  log (comparePair (Tuple 1 4))
