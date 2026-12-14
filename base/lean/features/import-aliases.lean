namespace JsonParser
  def parse (_source : String) : String := "json_ok"
end JsonParser

namespace TomlParser
  def parse (_source : String) : String := "toml_ok"
end TomlParser

open JsonParser renaming parse → parseJson
open TomlParser renaming parse → parseToml

def jsonResult : String := parseJson "{}"
def tomlResult : String := parseToml "a = 1"
