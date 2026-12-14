module NullSafety (findCity, cityOrUnknown) where

import Data.Maybe (fromMaybe)

findCity :: String -> Maybe String
findCity "BKY" = Just "Berkeley"
findCity _     = Nothing

cityOrUnknown :: String -> String
cityOrUnknown code = fromMaybe "unknown" (findCity code)

main :: IO ()
main = do
  putStrLn (cityOrUnknown "BKY")
  putStrLn (cityOrUnknown "ZZZ")
