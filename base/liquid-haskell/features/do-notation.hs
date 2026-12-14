module DoNotation (parseInt, addParsed) where

import Text.Read (readMaybe)

parseInt :: String -> Maybe Int
parseInt = readMaybe

addParsed :: String -> String -> Maybe Int
addParsed left right = do
  x <- parseInt left
  y <- parseInt right
  pure (x + y)

main :: IO ()
main = do
  print (addParsed "12" "30")
  print (addParsed "12" "bad")
