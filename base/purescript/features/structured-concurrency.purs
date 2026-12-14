-- Uses purescript-aff (`Effect.Aff`, `Control.Parallel`) for scoped tasks.
module StructuredConcurrency (scopedSum, main) where

import Prelude

import Control.Parallel (parallel, sequential)
import Effect (Effect)
import Effect.Aff (Aff, launchAff_)
import Effect.Class (liftEffect)
import Effect.Console (logShow)

scopedSum :: Aff Int
scopedSum =
  sequential (add <$> parallel (pure (2 * 21)) <*> parallel (pure (1 + 1)))

main :: Effect Unit
main = launchAff_ do
  total <- scopedSum
  liftEffect (logShow total)
