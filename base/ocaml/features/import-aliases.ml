module Json_parser = struct
  let parse _input = "json_ok"
end

module Toml_parser = struct
  let parse _input = "toml_ok"
end

let parse_json = Json_parser.parse
let parse_toml = Toml_parser.parse

let () =
  assert (parse_json "{}" = "json_ok");
  assert (parse_toml "a = 1" = "toml_ok");
  Printf.printf "%s, %s\n" (parse_json "{}") (parse_toml "a = 1")
