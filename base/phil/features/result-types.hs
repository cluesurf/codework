module ResultTypes (Result (..), parsePort, samples) where

import Text.Read (readMaybe)

data Result e a
  = Ok a
  | Err e
  deriving (Eq, Show)

parsePort :: String -> Result String Int
parsePort text =
  case readMaybe text of
    Nothing -> Err "invalid port"
    Just port
      | port >= 1 && port <= 65535 -> Ok port
      | otherwise -> Err "out of range"

samples :: (Result String Int, Result String Int, Result String Int)
samples = (parsePort "8080", parsePort "0", parsePort "abc")
