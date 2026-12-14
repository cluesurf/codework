module BoundedParameters (Token(..), largest, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log, logShow)

data Token = Token

largest :: forall a. Ord a => a -> a -> a
largest first second =
  if first >= second then first else second

-- largest Token Token fails at compile time because Token has no Ord instance.
main :: Effect Unit
main = do
  logShow (largest 7 12)
  log (largest "apple" "pear")
