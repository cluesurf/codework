-- Sibling modules JsonParser and TomlParser each export parse :: String -> String.
module ImportAliases (parseJson, parseToml) where

import qualified JsonParser as Json
import qualified TomlParser as Toml

parseJson :: String -> String
parseJson = Json.parse

parseToml :: String -> String
parseToml = Toml.parse

main :: IO ()
main = do
  putStrLn (parseJson "{}")
  putStrLn (parseToml "a = 1")
