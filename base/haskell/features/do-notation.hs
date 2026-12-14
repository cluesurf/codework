module DoNotation (addParsed) where

import Text.Read (readMaybe)

addParsed :: String -> String -> Maybe Int
addParsed left right = do
  x <- readMaybe left
  y <- readMaybe right
  pure (x + y)

main :: IO ()
main = do
  print (addParsed "12" "30")
  print (addParsed "12" "bad")
