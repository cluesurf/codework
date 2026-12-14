module ResultTypes (parsePort, main) where

import Prelude

import Data.Either (Either(..))
import Data.Int (fromString)
import Data.Maybe (Maybe(..))
import Effect (Effect)
import Effect.Console (logShow)

parsePort :: String -> Either String Int
parsePort text = case fromString text of
  Nothing -> Left "invalid port"
  Just port
    | port >= 1 && port <= 65535 -> Right port
    | otherwise -> Left "out of range"

main :: Effect Unit
main = do
  logShow (parsePort "8080")
  logShow (parsePort "0")
  logShow (parsePort "abc")
