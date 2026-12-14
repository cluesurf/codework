module ResultTypes (parsePort) where

import Text.Read (readMaybe)

parsePort :: String -> Either String Int
parsePort text =
  case readMaybe text of
    Nothing -> Left "invalid port"
    Just port
      | port >= 1 && port <= 65535 -> Right port
      | otherwise -> Left "out of range"
