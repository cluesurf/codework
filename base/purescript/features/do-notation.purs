module DoNotation (addParsed, main) where

import Prelude

import Data.Int (fromString)
import Data.Maybe (Maybe)
import Effect (Effect)
import Effect.Console (logShow)

addParsed :: String -> String -> Maybe Int
addParsed left right = do
  x <- fromString left
  y <- fromString right
  pure (x + y)

main :: Effect Unit
main = do
  logShow (addParsed "12" "30")
  logShow (addParsed "12" "bad")
