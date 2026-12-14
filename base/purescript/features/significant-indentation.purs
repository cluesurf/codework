module SignificantIndentation (classifySign, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

classifySign :: Int -> String
classifySign n =
  if n > 0 then
    "positive"
  else if n == 0 then
    "zero"
  else
    "negative"

main :: Effect Unit
main = do
  log (classifySign 5)
  log (classifySign 0)
  log (classifySign (-2))
