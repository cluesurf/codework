From Coq Require Import String.
Open Scope string_scope.

Class Format (A : Type) := {
  format_value : A -> string
}.

(* Lower priority numbers win during Rocq typeclass instance search. *)
Instance format_generic {A : Type} : Format A | 100 := {
  format_value := fun _ => "generic"
}.

Instance format_nat : Format nat | 1 := {
  format_value := fun _ => "int"
}.

Example specific_nat : format_value 42 = "int" := eq_refl.
Example fallback_bool : format_value true = "generic" := eq_refl.
