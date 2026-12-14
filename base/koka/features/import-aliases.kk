// Sibling modules json-parser and toml-parser each export `pub fun parse(input : string) : string`.
module import-aliases

import json = json-parser
import toml = toml-parser

pub fun parse-json(input : string) : string
  json/parse(input)

pub fun parse-toml(input : string) : string
  toml/parse(input)

pub fun main()
  println(parse-json("{}"))
  println(parse-toml("a = 1"))
