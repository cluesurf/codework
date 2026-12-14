import { parse as parseJson } from './json-parser.jsx'
import { parse as parseToml } from './toml-parser.jsx'

export function parseBoth(jsonText, tomlText) {
  return {
    json: parseJson(jsonText),
    toml: parseToml(tomlText),
  }
}
