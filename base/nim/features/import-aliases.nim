import json_parser as jsonMod
import toml_parser as tomlMod

template parseJson(input: string): string =
  jsonMod.parse(input)

template parseToml(input: string): string =
  tomlMod.parse(input)

echo parseJson("{}")
echo parseToml("a = 1")
