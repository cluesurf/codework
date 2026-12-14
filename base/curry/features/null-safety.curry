module NullSafety (findCity, cityOrUnknown) where

findCity :: String -> Maybe String
findCity "BKY" = Just "Berkeley"
findCity _     = Nothing

cityOrUnknown :: String -> String
cityOrUnknown code =
  case findCity code of
    Just city -> city
    Nothing   -> "unknown"

main :: IO ()
main = do
  putStrLn (cityOrUnknown "BKY")
  putStrLn (cityOrUnknown "ZZZ")
