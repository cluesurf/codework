import { parse as parseJson } from './json-parser.bicep'
import { parse as parseToml } from './toml-parser.bicep'

output fromJson object = parseJson('{"port":8080}')
output fromToml object = parseToml('port = 8080')
