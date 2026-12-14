-- elm.json configures source-directories and dependencies for `greet-cli`:
--   elm make src/GreetCli.elm --optimize --output=dist/greet-cli.js
module GreetCli exposing (greet, main)

import Html exposing (Html, text)


greet : String -> String
greet name =
    "Hello, " ++ name ++ "!"


main : Html msg
main =
    text (greet "Ada")
