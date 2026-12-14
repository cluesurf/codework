From Coq Require Import Floats.
Open Scope float_scope.

Definition hypotenuse (width height : float) : float :=
  let square (value : float) : float := value * value in
  sqrt (square width + square height).

Example hyp_3_4 : PrimFloat.eqb (hypotenuse 3.0 4.0) 5.0 = true := eq_refl.
Example hyp_5_12 : PrimFloat.eqb (hypotenuse 5.0 12.0) 13.0 = true := eq_refl.
