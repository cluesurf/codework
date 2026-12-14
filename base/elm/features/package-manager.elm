-- elm.json (package manifest for demo/hello-demo):
--   { "type": "application", "source-directories": [ "src" ],
--     "elm-version": "0.19.1",
--     "dependencies": { "direct": { "elm/core": "1.0.5", "elm/html": "1.0.0" } } }
-- Install dependencies and build with Elm's built-in toolchain:
--   elm install elm/html
--   elm make src/Main.elm --output=hello-demo.js
module Main exposing (main)

import Html exposing (Html, text)


main : Html msg
main =
    text "hello-demo ready"
