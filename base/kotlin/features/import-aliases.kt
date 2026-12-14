package parsers

import parsers.JsonParser.parse as parseJson
import parsers.TomlParser.parse as parseToml

object JsonParser {
    fun parse(input: String): String = if (input.startsWith("{")) "json_ok" else "json_err"
}

object TomlParser {
    fun parse(input: String): String = if ("=" in input) "toml_ok" else "toml_err"
}

fun main() {
    println(parseJson("{}"))
    println(parseToml("a = 1"))
}
