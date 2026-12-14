module StringLiterals (greeting, main) where

import Prelude

import Data.String.CodeUnits (length)
import Effect (Effect)
import Effect.Console (log, logShow)

greeting :: String
greeting = "Hello, \"world\"\n"

main :: Effect Unit
main = do
  log greeting
  logShow (length greeting)
