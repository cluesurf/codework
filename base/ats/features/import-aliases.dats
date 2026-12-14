#include "share/atspre_staload.hats"

// Qualified staload aliases separate identical exported symbol names from two modules:
//   json_parser.sats: fun parse (input: string): string
//   toml_parser.sats: fun parse (input: string): string
staload JP = "json_parser.sats"
staload TP = "toml_parser.sats"

macdef parse_json = $JP.parse
macdef parse_toml = $TP.parse

implement main0 () = let
  val json_result = parse_json ("{}")
  val toml_result = parse_toml ("a = 1")
  val () = assertloc (json_result = "json_ok")
  val () = assertloc (toml_result = "toml_ok")
in
  println! (json_result, ", ", toml_result)
end
