(* Assumes interfaces JsonParser and TomlParser each export Parse (src: TEXT): TEXT. *)
MODULE ImportAliases;

IMPORT JsonParser AS Json;
IMPORT TomlParser AS Toml;

VAR
  jsonResult: TEXT;
  tomlResult: TEXT;
BEGIN
  jsonResult := Json.Parse ("{}");
  tomlResult := Toml.Parse ("a = 1");
  EVAL jsonResult;
  EVAL tomlResult;
END ImportAliases.
