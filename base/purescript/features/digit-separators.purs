module DigitSeparators (oneMillion, matchesPlain, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

oneMillion :: Int
oneMillion = 1_000_000

matchesPlain :: Boolean
matchesPlain = oneMillion == 1000000

main :: Effect Unit
main = do
  logShow oneMillion
  logShow matchesPlain
