module MultilineStrings (address, lineCount, main) where

import Prelude

import Data.Array (length)
import Data.String (Pattern(..), split)
import Effect (Effect)
import Effect.Console (log, logShow)

address :: String
address =
  """Line 1
Line 2"""

lineCount :: Int
lineCount = length (split (Pattern "\n") address)

main :: Effect Unit
main = do
  log address
  logShow lineCount
