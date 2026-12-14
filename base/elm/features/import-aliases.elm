module ImportAliases exposing (parseJson, parseToml, samples)

import Json.Parser as JsonParser
import Toml.Parser as TomlParser


parseJson : String -> String
parseJson =
    JsonParser.parse


parseToml : String -> String
parseToml =
    TomlParser.parse


samples : ( String, String )
samples =
    ( parseJson "{}"
    , parseToml "a = 1"
    )
