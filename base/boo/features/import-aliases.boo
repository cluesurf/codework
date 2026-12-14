# Alias identically named exports from separate modules without collision.
import json_parser.parse as parse_json
import toml_parser.parse as parse_toml

def parseBoth() as (string):
    return (parse_json("{}"), parse_toml("a = 1"))

jsonResult, tomlResult = parseBoth()
print("$(jsonResult), $(tomlResult)")
