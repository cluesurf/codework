module NestedBlockComments (activeValue, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

activeValue :: Int
activeValue =
  {- Disabled draft expression:
     {- 10 + 20 -}
     fallback = 0
  -}
  42

main :: Effect Unit
main = logShow activeValue
