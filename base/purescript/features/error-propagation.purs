module ErrorPropagation (parsePort, checkPrivileged, openPort, main) where

import Prelude

import Data.Either (Either(..))
import Data.Int (fromString)
import Data.Maybe (Maybe(..))
import Effect (Effect)
import Effect.Console (logShow)

parsePort :: String -> Either String Int
parsePort raw = case fromString raw of
  Just n | n >= 1 && n <= 65535 -> Right n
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

main :: Effect Unit
main = do
  logShow (openPort "8080")
  logShow (openPort "80")
