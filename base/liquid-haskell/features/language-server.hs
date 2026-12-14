-- Haskell Language Server (haskell-language-server-wrapper) provides LSP hover,
-- go-to-definition, and Liquid Haskell plugin diagnostics via cabal or hie.yaml.
-- Hovering over greet reports: greet :: String -> String
module LanguageServer (greet) where

greet :: String -> String
greet name = "Hello, " ++ name ++ "!"

main :: IO ()
main = putStrLn (greet "Ada")
