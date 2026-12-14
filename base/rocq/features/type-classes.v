From Coq Require Import String DecimalString.
Open Scope string_scope.

Class Printable (A : Type) := {
  render : A -> string
}.

Instance print_nat : Printable nat := {
  render := fun n => NilZero.string_of_uint (Nat.to_uint n)
}.

Instance print_bool : Printable bool := {
  render := fun b => if b then "true" else "false"
}.

Definition format_pair {A B : Type} `{Printable A} `{Printable B} (a : A) (b : B) : string :=
  render a ++ ", " ++ render b.

Example pair_rendered : format_pair 7 true = "7, true" := eq_refl.
