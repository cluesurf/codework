module SequencePatterns (endsSum, main) where

import Prelude

import Data.Array (head, last)
import Data.Maybe (fromMaybe)
import Effect (Effect)
import Effect.Console (logShow)

endsSum :: Array Int -> Int
endsSum items = case items of
  [] -> 0
  [ only ] -> only
  [ first, lastItem ] -> first + lastItem
  xs -> fromMaybe 0 (add <$> head xs <*> last xs)

main :: Effect Unit
main = do
  logShow (endsSum [ 10, 20, 30, 5 ])
  logShow (endsSum [ 9 ])
  logShow (endsSum [])
