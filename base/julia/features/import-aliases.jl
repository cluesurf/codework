module JsonParser
    parse_document(source::String)::String = "json_ok"
end

module TomlParser
    parse_document(source::String)::String = "toml_ok"
end

import .JsonParser: parse_document as parse_json
import .TomlParser: parse_document as parse_toml

println("parse_json -> ", parse_json("{}"))
println("parse_toml -> ", parse_toml("a = 1"))
