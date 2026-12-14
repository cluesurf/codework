module DoNotation (parseInt, addParsed) where

import Data.Char (isDigit, ord)

parseInt :: String -> Maybe Int
parseInt [] = Nothing
parseInt chars
  | all isDigit chars = Just (foldl (\acc c -> acc * 10 + (ord c - ord '0')) 0 chars)
  | otherwise         = Nothing

addParsed :: String -> String -> Maybe Int
addParsed first second = do
  x <- parseInt first
  y <- parseInt second
  return (x + y)

main :: IO ()
main = do
  print (addParsed "12" "30")
  print (addParsed "12" "bad")
