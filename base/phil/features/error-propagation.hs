module ErrorPropagation (parsePort, checkPrivileged, openPort, samples) where

import Text.Read (readMaybe)

parsePort :: String -> Either String Int
parsePort raw =
  case readMaybe raw of
    Just port | port >= 1 && port <= 65535 -> Right port
    Just _ -> Left "out of range"
    Nothing -> Left "invalid port"

checkPrivileged :: Int -> Either String Int
checkPrivileged port
  | port < 1024 = Left "privileged port"
  | otherwise = Right port

openPort :: String -> Either String Int
openPort raw = do
  port <- parsePort raw
  checkPrivileged port

samples :: (Either String Int, Either String Int)
samples = (openPort "8080", openPort "80")
