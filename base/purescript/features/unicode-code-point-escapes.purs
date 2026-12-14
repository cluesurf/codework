module UnicodeCodePointEscapes (badge, scalarValues, main) where

import Prelude

import Data.Enum (fromEnum)
import Data.String.CodePoints (toCodePointArray)
import Effect (Effect)
import Effect.Console (log, logShow)

badge :: String
badge = "\x03BB \x1F680"

scalarValues :: Array Int
scalarValues = map fromEnum (toCodePointArray badge)

main :: Effect Unit
main = do
  log badge
  logShow scalarValues
