xquery version "3.1";

import module namespace json-parser = "https://example.com/json-parser" at "json-parser.xq";
import module namespace toml-parser = "https://example.com/toml-parser" at "toml-parser.xq";

let $parse-json := json-parser:parse#1
let $parse-toml := toml-parser:parse#1
return (
  $parse-json("{}"),
  $parse-toml("a = 1")
)
