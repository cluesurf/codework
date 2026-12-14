// Each module exports `parse`; aliases prevent name collisions in one scope.
#import "json-parser.typ": parse as parse-json
#import "toml-parser.typ": parse as parse-toml

#let json-result = parse-json("{}")
#let toml-result = parse-toml("a = 1")

#assert.eq(json-result, "json_ok")
#assert.eq(toml-result, "toml_ok")
