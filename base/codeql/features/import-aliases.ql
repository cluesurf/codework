module JsonParser {
  bindingset[s]
  string parse(string s) { result = "json:" + s }
}

module TomlParser {
  bindingset[s]
  string parse(string s) { result = "toml:" + s }
}

import JsonParser as Json
import TomlParser as Toml

select Json::parse("{}"), Toml::parse("a=1")
