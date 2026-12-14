import { parse as parseJson } from './json-parser.js'
import { parse as parseToml } from './toml-parser.js'

export function parseBoth(jsonText, tomlText) {
  return {
    json: parseJson(jsonText),
    toml: parseToml(tomlText),
  }
}
