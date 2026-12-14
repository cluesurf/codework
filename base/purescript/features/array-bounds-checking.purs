module ArrayBoundsChecking (readAt, readAtChecked, main) where

import Prelude

import Data.Array ((!!))
import Data.Maybe (Maybe(..))
import Effect (Effect)
import Effect.Console (logShow)
import Partial.Unsafe (unsafeCrashWith)

readAt :: Array Int -> Int -> Maybe Int
readAt nums idx = nums !! idx

readAtChecked :: Array Int -> Int -> Int
readAtChecked nums idx = case nums !! idx of
  Just value -> value
  Nothing -> unsafeCrashWith ("index out of bounds: " <> show idx)

main :: Effect Unit
main = do
  let nums = [ 10, 20, 30 ]
  logShow (readAt nums 2)
  logShow (readAt nums 5)
  logShow (readAtChecked nums 2)
