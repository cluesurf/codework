import Data.Maybe (fromMaybe)

findCity :: String -> Maybe String
findCity "BKY" = Just "Berkeley"
findCity _     = Nothing

resolveCity :: String -> String
resolveCity code = fromMaybe "unknown" (findCity code)

main :: IO ()
main = print (resolveCity "BKY", resolveCity "ZZZ")
