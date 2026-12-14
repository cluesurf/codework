module ErrorPropagation (parsePort, checkPrivileged, openPort) where

import Text.Read (readMaybe)

parsePort :: String -> Either String Int
parsePort raw =
  case readMaybe raw of
    Nothing -> Left "invalid port"
    Just port -> Right port

checkPrivileged :: Int -> Either String Int
checkPrivileged port
  | port < 1024 = Left "privileged port"
  | otherwise = Right port

openPort :: String -> Either String Int
openPort raw = do
  port <- parsePort raw
  checkPrivileged port

main :: IO ()
main = do
  print (openPort "8080")
  print (openPort "80")
