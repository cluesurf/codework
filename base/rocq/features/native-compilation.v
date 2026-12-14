(* Extract verified Rocq code to OCaml and compile with `ocamlopt` into a
   standalone native machine-code executable:
     coqc Hello.v && ocamlopt -o hello hello.ml && ./hello *)
From Coq Require Import String Extraction ExtrOcamlBasic ExtrOcamlString.
Open Scope string_scope.

Definition hello : string := "Hello, Ada!".

Example hello_text : hello = "Hello, Ada!" := eq_refl.

Extraction Language OCaml.
Extraction hello.
