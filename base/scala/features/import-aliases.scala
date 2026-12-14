object jsonParser:
  def parse(input: String): String =
    if input.trim.startsWith("{") then "json_ok" else "json_error"

object tomlParser:
  def parse(input: String): String =
    if input.contains("=") then "toml_ok" else "toml_error"

import jsonParser.parse as parseJson
import tomlParser.parse as parseToml

@main def run(): Unit =
  println(parseJson("{}"))
  println(parseToml("a = 1"))
