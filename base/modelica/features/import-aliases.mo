package json_parser
  function parse
    input String text;
    output String result = "json:" + text;
  end parse;
end json_parser;

package toml_parser
  function parse
    input String text;
    output String result = "toml:" + text;
  end parse;
end toml_parser;

model AliasDemo
  import parse_json = json_parser.parse;
  import parse_toml = toml_parser.parse;
  constant String a = parse_json("{}");
  constant String b = parse_toml("k = 1");
end AliasDemo;
