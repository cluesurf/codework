// Across files, ES module imports alias colliding names with `as`:
// import { parse as parseJson } from "./json-parser";
// import { parse as parseToml } from "./toml-parser";
namespace jsonParser {
  export function parse(text: string): string {
    return text.startsWith("{") ? "json_ok" : "json_error";
  }
}

namespace tomlParser {
  export function parse(text: string): string {
    return text.includes("=") ? "toml_ok" : "toml_error";
  }
}

const parseJson = jsonParser.parse;
const parseToml = tomlParser.parse;

assert(parseJson("{}") == "json_ok");
assert(parseToml("a = 1") == "toml_ok");
