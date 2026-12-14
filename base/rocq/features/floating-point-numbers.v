From Coq Require Import Floats.
Open Scope float_scope.

Definition pi : float := 3.141592653589793.

Definition circle_area (radius : float) : float :=
  pi * radius * radius.

Definition pos_inf : float := 1.0 / 0.0.
Definition nan_val : float := 0.0 / 0.0.

Example area_approx : PrimFloat.ltb 19.63495 (circle_area 2.5) = true := eq_refl.
Example is_pos_infinity : PrimFloat.eqb pos_inf infinity = true := eq_refl.
Example nan_is_nan : is_nan nan_val = true := eq_refl.
Example nan_not_self_equal : PrimFloat.eqb nan_val nan_val = false := eq_refl.
