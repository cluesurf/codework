From Coq Require Import String Extraction ExtrOcamlBasic ExtrOcamlString.
Open Scope string_scope.

Definition greet (name : string) : string :=
  "Hello, " ++ name ++ "!".

Example greet_verified : greet "Ada" = "Hello, Ada!" := eq_refl.

(* Transpile the typed Rocq definition into readable OCaml source code. *)
Extraction Language OCaml.
Extraction greet.
