-- Companion TypeErasure.js:
--   export const runtimeTag = (value) => value.constructor.name;
module TypeErasure (Box(..), sameRuntimeBox, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

data Box a = Box a

foreign import runtimeTag :: forall a. a -> String

-- Type parameters are erased at runtime; both boxes share one JS constructor.
sameRuntimeBox :: Boolean
sameRuntimeBox = runtimeTag (Box 1) == runtimeTag (Box "a")

main :: Effect Unit
main = logShow sameRuntimeBox
