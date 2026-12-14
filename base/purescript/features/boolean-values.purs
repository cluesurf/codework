module BooleanValues (isReady, hasError, canProceed, failed, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

isReady :: Boolean
isReady = true

hasError :: Boolean
hasError = false

canProceed :: Boolean
canProceed = isReady && not hasError

failed :: Boolean
failed = not isReady || hasError

-- Using Int 1 where Boolean is required fails with a static type error.
main :: Effect Unit
main = do
  logShow canProceed
  logShow failed
  logShow (false || (3 > 5))
