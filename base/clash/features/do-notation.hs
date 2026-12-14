module DoNotation where

import Clash.Prelude
import Text.Read (readMaybe)

parseInt :: String -> Maybe Int
parseInt = readMaybe

sumParsed :: String -> String -> Maybe Int
sumParsed a b = do
  x <- parseInt a
  y <- parseInt b
  pure (x + y)

results :: (Maybe Int, Maybe Int)
results = (sumParsed "12" "30", sumParsed "12" "oops")
