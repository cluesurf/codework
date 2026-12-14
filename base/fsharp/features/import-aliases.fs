module JsonParser =
    let parse (_: string) = "json_ok"

module TomlParser =
    let parse (_: string) = "toml_ok"

module Json = JsonParser
module Toml = TomlParser

let parseJson = Json.parse
let parseToml = Toml.parse

printfn "%s" (parseJson "{}")
printfn "%s" (parseToml "a = 1")
