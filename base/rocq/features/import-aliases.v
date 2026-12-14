From Coq Require Import String.
Open Scope string_scope.

Module JsonParser.
  Definition parse (_ : string) : string := "json_ok".
End JsonParser.

Module TomlParser.
  Definition parse (_ : string) : string := "toml_ok".
End TomlParser.

Notation parse_json := JsonParser.parse.
Notation parse_toml := TomlParser.parse.

Example call_json : parse_json "{}" = "json_ok" := eq_refl.
Example call_toml : parse_toml "a = 1" = "toml_ok" := eq_refl.
