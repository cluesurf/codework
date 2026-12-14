module NullSafety (findCity, cityOrUnknown, samples) where

import Data.Maybe (fromMaybe)

findCity :: String -> Maybe String
findCity "BKY" = Just "Berkeley"
findCity _ = Nothing

cityOrUnknown :: String -> String
cityOrUnknown code = fromMaybe "unknown" (findCity code)

samples :: (String, String)
samples = (cityOrUnknown "BKY", cityOrUnknown "ZZZ")
