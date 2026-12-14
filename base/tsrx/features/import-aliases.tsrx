// Across files, TSRX uses standard ES module `as` aliases:
// import { parse as parse_json } from './json_parser'
// import { parse as parse_toml } from './toml_parser'
namespace json_parser {
  export function parse(text: string): string {
    return text.startsWith('{') ? 'json_ok' : 'json_error'
  }
}

namespace toml_parser {
  export function parse(text: string): string {
    return text.includes('=') ? 'toml_ok' : 'toml_error'
  }
}

import parse_json = json_parser.parse
import parse_toml = toml_parser.parse

console.log(parse_json('{}'))
console.log(parse_toml('a = 1'))
