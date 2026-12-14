module HigherRankTypes (applyToBoth, main) where

import Prelude

import Data.Array (length)
import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (logShow)

applyToBoth
  :: (forall a. Array a -> Int)
  -> Array Int
  -> Array String
  -> Tuple Int Int
applyToBoth transform numbers words =
  Tuple (transform numbers) (transform words)

-- Passing an Int-only length function fails at compile time.
main :: Effect Unit
main = logShow (applyToBoth length [ 1, 2, 3 ] [ "a", "b" ])
