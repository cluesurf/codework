From Coq Require Import ZArith.
Open Scope Z_scope.

Definition mask_a : Z := 12. (* 0b1100 *)
Definition mask_b : Z := 10. (* 0b1010 *)

Definition bit_and : Z := Z.land mask_a mask_b.
Definition bit_or : Z := Z.lor mask_a mask_b.
Definition bit_xor : Z := Z.lxor mask_a mask_b.
Definition bit_not4 : Z := Z.land (Z.lnot mask_a) 15.

Example bitwise_results :
  (bit_and, bit_or, bit_xor, bit_not4) = (8, 14, 6, 3) := eq_refl.
