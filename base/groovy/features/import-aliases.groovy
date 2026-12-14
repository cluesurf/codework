import static JsonParser.parse as parseJson
import static TomlParser.parse as parseToml

class JsonParser {
    static String parse(String input) {
        return input.startsWith('{') ? 'json_ok' : 'json_err'
    }
}

class TomlParser {
    static String parse(String input) {
        return input.contains('=') ? 'toml_ok' : 'toml_err'
    }
}

assert parseJson('{}') == 'json_ok'
assert parseToml('a = 1') == 'toml_ok'
println([parseJson('{}'), parseToml('a = 1')])
