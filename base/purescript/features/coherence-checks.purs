module CoherenceChecks (Score(..), class Summarizable, summarize, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

newtype Score = Score Int

class Summarizable a where
  summarize :: a -> String

instance Summarizable Score where
  summarize (Score n) = "score: " <> show n

-- Declaring a second `instance Summarizable Score` is rejected at compile time
-- with an OverlappingInstances coherence error.

main :: Effect Unit
main = log (summarize (Score 10))
