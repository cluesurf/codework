module NullSafety

import Data.Maybe

findCity : String -> Maybe String
findCity "BKY" = Just "Berkeley"
findCity _ = Nothing

cityOrUnknown : String -> String
cityOrUnknown code = fromMaybe "unknown" (findCity code)
