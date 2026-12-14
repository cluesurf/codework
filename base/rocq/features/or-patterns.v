From Coq Require Import String.
Open Scope string_scope.

Definition is_weekend (day : string) : bool :=
  match day with
  | "Sat" | "Sun" => true
  | _ => false
  end.

Example sat_weekend : is_weekend "Sat" = true := eq_refl.
Example sun_weekend : is_weekend "Sun" = true := eq_refl.
Example mon_weekday : is_weekend "Mon" = false := eq_refl.
