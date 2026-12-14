import { parse as parseJson } from "./json_parser";
import { parse as parseToml } from "./toml_parser";

export function parseInputs(): [string, string] {
  const jsonStatus: string = parseJson("{}");
  const tomlStatus: string = parseToml("a = 1");
  return [jsonStatus, tomlStatus];
}

console.log(parseInputs());
