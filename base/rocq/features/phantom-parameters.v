From Coq Require Import String DecimalString.
Open Scope string_scope.

Inductive UserTag : Type := .
Inductive OrderTag : Type := .

Record TaggedId (Tag : Type) := MkTaggedId {
  raw_id : nat
}.

Definition find_user (id : TaggedId UserTag) : string :=
  "user#" ++ NilZero.string_of_uint (Nat.to_uint (raw_id UserTag id)).

Example valid_user : find_user (MkTaggedId UserTag 7) = "user#7" := eq_refl.

Fail Check find_user (MkTaggedId OrderTag 7).
