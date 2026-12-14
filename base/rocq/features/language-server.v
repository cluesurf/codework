(* Official LSP servers (`coq-lsp` and `vscoq-language-server`) expose hover
   signatures, interactive goal states, and go-to-definition for every binding. *)
From Coq Require Import String.
Open Scope string_scope.

Definition greet (name : string) : string :=
  "Hello, " ++ name ++ "!".

About greet.
Check greet : string -> string.
