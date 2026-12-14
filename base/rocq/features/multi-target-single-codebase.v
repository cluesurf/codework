From Coq Require Import String Extraction.
Open Scope string_scope.

Definition greet (name : string) : string :=
  "Hello, " ++ name ++ "!".

Example greet_ada : greet "Ada" = "Hello, Ada!" := eq_refl.

(* Extract the exact same verified codebase to both OCaml and Haskell. *)
Extraction Language OCaml.
Extraction greet.

Extraction Language Haskell.
Extraction greet.
