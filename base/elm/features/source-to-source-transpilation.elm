-- Transpile typed Elm source into readable JavaScript:
--   elm make src/SourceToSourceTranspilation.elm --output=greet.js
module SourceToSourceTranspilation exposing (greet, sample)


greet : String -> String
greet name =
    "Hello, " ++ name ++ "!"


sample : String
sample =
    greet "Ada"
