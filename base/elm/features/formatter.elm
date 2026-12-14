-- Rewrite source deterministically into canonical Elm style with elm-format:
--   elm-format --yes Formatter.elm
module Formatter exposing (greet, sample)


greet : String -> String
greet name =
    if String.isEmpty name then
        "Hello!"

    else
        "Hello, " ++ name ++ "!"


sample : String
sample =
    greet "Ada"
