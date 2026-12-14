module NullSafety (findCity, cityOrUnknown, main) where

import Prelude

import Data.Maybe (Maybe(..), fromMaybe)
import Effect (Effect)
import Effect.Console (log)

findCity :: String -> Maybe String
findCity "BKY" = Just "Berkeley"
findCity _ = Nothing

cityOrUnknown :: String -> String
cityOrUnknown code = fromMaybe "unknown" (findCity code)

main :: Effect Unit
main = do
  log (cityOrUnknown "BKY")
  log (cityOrUnknown "ZZZ")
