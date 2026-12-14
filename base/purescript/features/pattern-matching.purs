module PatternMatching (classifyScore, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

classifyScore :: Int -> String
classifyScore score = case score of
  100 -> "perfect"
  n | n >= 80 && n <= 99 -> "strong"
  n | n >= 60 && n <= 79 -> "passing"
  _ -> "retry"

main :: Effect Unit
main = do
  log (classifyScore 100)
  log (classifyScore 88)
  log (classifyScore 65)
  log (classifyScore 42)
