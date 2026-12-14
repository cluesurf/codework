import "json_parser" for parse as parseJson
import "toml_parser" for parse as parseToml

var jsonDoc = parseJson.call("{\"ok\": true}")
var tomlDoc = parseToml.call("ok = true")
System.print([jsonDoc, tomlDoc])
