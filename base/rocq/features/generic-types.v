From Coq Require Import List String.
Import ListNotations.
Open Scope string_scope.

Definition first_or_default {T : Type} (items : list T) (fallback : T) : T :=
  match items with
  | nil => fallback
  | head :: _ => head
  end.

Example first_nat : first_or_default [10; 20] 0 = 10 := eq_refl.
Example fallback_str : first_or_default (@nil string) "none" = "none" := eq_refl.
