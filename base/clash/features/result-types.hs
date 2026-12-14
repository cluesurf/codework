module ResultTypes where

import Clash.Prelude
import Text.Read (readMaybe)

parsePort :: String -> Either String Int
parsePort text =
  case readMaybe text of
    Nothing -> Left "invalid integer"
    Just port
      | port >= 1 && port <= 65535 -> Right port
      | otherwise                  -> Left "port out of range"

samples :: (Either String Int, Either String Int, Either String Int)
samples = (parsePort "8080", parsePort "0", parsePort "abc")
