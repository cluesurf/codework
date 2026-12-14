-- Start Elm's official LSP server (`@elm-tooling/elm-language-server`):
--   elm-language-server --stdio
-- Hovering `greet` reports `greet : String -> String` and its source span.
module LanguageServer exposing (greet, sample)


greet : String -> String
greet name =
    "Hello, " ++ name ++ "!"


sample : String
sample =
    greet "Ada"
