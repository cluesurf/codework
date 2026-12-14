-- Compile identical optimized JS output across build directories and timestamps:
--   elm make src/Hello.elm --optimize --output=build_dir_1/hello.js
--   elm make src/Hello.elm --optimize --output=build_dir_2/hello.js
--   sha256sum build_dir_1/hello.js build_dir_2/hello.js
module Hello exposing (greeting, main)

import Html exposing (Html, text)


greeting : String
greeting =
    "Hello, Ada!"


main : Html msg
main =
    text greeting
