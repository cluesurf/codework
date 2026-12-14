From Coq Require Import ZArith String DecimalString.
Open Scope Z_scope.
Open Scope string_scope.

Record Meters := MkMeters { meters_val : Z }.

Coercion MkMeters : Z >-> Meters.

Definition walk_distance (d : Meters) : string :=
  NilZero.string_of_int (Z.to_int (meters_val d)) ++ "m".

Example walk_coerced : walk_distance 5%Z = "5m" := eq_refl.
Example walk_explicit : walk_distance (MkMeters 12%Z) = "12m" := eq_refl.
