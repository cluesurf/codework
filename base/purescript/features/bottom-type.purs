module BottomType (fail, requirePositive, main) where

import Prelude

import Data.Void (Void, absurd)
import Effect (Effect)
import Effect.Console (logShow)
import Partial.Unsafe (unsafeCrashWith)

fail :: String -> Void
fail = unsafeCrashWith

requirePositive :: Int -> Int
requirePositive n =
  if n > 0 then
    n
  else
    absurd (fail "expected a positive integer")

main :: Effect Unit
main = logShow (requirePositive 8)
