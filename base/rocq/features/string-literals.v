From Coq Require Import Ascii String.
Open Scope string_scope.

(* Double quotes escape as "" and ASCII 10 produces a line feed. *)
Definition greeting : string :=
  "Hello, ""world""" ++ String "010"%char "".

Example greeting_length : String.length greeting = 15 := eq_refl.
