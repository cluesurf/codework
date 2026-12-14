-- Start PureScript's IDE server via purescript-language-server (`purs ide server`):
--   LSP hover on `greet` reports: greet :: String -> String
--   LSP textDocument/definition jumps to line 10 below.
module LanguageServer (greet, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

greet :: String -> String
greet name = "Hello, " <> name <> "!"

main :: Effect Unit
main = log (greet "Ada")
