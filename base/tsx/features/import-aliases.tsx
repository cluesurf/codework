// Across ES module files, rename colliding exports with `as`:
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

import parseJson = jsonParser.parse;
import parseToml = tomlParser.parse;

export const parsed: readonly [string, string] = [parseJson("{}"), parseToml("a = 1")];
console.log(parsed);
