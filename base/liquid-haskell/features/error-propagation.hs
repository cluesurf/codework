module ErrorPropagation (parsePort, checkPrivileged, openPort) where

import Text.Read (readMaybe)

parsePort :: String -> Either String Int
parsePort raw =
  case readMaybe raw of
    Just port | port >= 1 && port <= 65535 -> Right port
    _                                      -> Left "invalid port"

checkPrivileged :: Int -> Either String Int
checkPrivileged port
  | port < 1024 = Left "privileged port"
  | otherwise   = Right port

openPort :: String -> Either String Int
openPort raw = parsePort raw >>= checkPrivileged

main :: IO ()
main = do
  print (openPort "8080")
  print (openPort "80")
