From Coq Require Import Floats.
Open Scope float_scope.

Definition π : float := 3.14159.

Definition circle_area (radius : float) : float :=
  let δ := radius * radius in
  π * δ.

Example unit_circle : circle_area 1.0 = π := eq_refl.
Example radius_two : PrimFloat.ltb 12.5663 (circle_area 2.0) = true := eq_refl.
