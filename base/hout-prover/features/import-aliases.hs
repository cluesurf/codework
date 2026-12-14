module Main where

import qualified JsonParser as JSON
import qualified TomlParser as TOML

parseJson :: String -> String
parseJson = JSON.parse

parseToml :: String -> String
parseToml = TOML.parse

main :: IO ()
main = print (parseJson "{}", parseToml "a = 1")
