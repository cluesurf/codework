module ImportAliases (parseJson, parseToml, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)
import JsonParser as Json
import TomlParser as Toml

parseJson :: String -> String
parseJson = Json.parse

parseToml :: String -> String
parseToml = Toml.parse

main :: Effect Unit
main = do
  log (parseJson "{}")
  log (parseToml "a = 1")
