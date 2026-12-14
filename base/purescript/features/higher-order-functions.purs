module HigherOrderFunctions (applyTwice, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

applyTwice :: forall a. (a -> a) -> a -> a
applyTwice fn value = fn (fn value)

main :: Effect Unit
main = do
  logShow (applyTwice (\x -> x + 3) 4)
  logShow (applyTwice (\x -> x * 2) 3)
