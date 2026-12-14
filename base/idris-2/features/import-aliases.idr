module ImportAliases

import JsonParser as Json
import TomlParser as Toml

parseJson : String -> String
parseJson = Json.parse

parseToml : String -> String
parseToml = Toml.parse

jsonOutcome : String
jsonOutcome = parseJson "{}"

tomlOutcome : String
tomlOutcome = parseToml "a = 1"
