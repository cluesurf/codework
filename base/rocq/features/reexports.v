From Coq Require Import ZArith.
Open Scope Z_scope.

Module MathInternal.
  Definition clamp (x lo hi : Z) : Z :=
    if x <? lo then lo else if hi <? x then hi else x.
End MathInternal.

Module Prelude.
  Export MathInternal.
End Prelude.

Module Main.
  Import Prelude.
  Example clamp_hi : clamp 15 0 10 = 10 := eq_refl.
  Example clamp_lo : clamp (-2) 0 10 = 0 := eq_refl.
End Main.
