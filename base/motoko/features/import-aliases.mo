// Object-pattern imports rename colliding exports into distinct local bindings.
import { parse = parseJson } "./json_parser";
import { parse = parseToml } "./toml_parser";

let jsonStatus : Text = parseJson("{}");
let tomlStatus : Text = parseToml("a = 1");

assert (jsonStatus == "json_ok");
assert (tomlStatus == "toml_ok");
