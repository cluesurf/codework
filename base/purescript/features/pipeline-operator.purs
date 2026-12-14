module PipelineOperator (normalizeName, main) where

import Prelude

import Data.Array (filter)
import Data.String (Pattern(..), joinWith, split, toLower, toUpper, trim)
import Data.String.CodeUnits (drop, take)
import Effect (Effect)
import Effect.Console (log)

capitalize :: String -> String
capitalize word = toUpper (take 1 word) <> toLower (drop 1 word)

normalizeName :: String -> String
normalizeName raw =
  raw
    # trim
    # split (Pattern " ")
    # filter (_ /= "")
    # map capitalize
    # joinWith " "

main :: Effect Unit
main = log (normalizeName " ada lovelace ")
