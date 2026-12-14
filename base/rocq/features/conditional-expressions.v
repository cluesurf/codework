From Coq Require Import ZArith String.
Open Scope Z_scope.

Definition classify (temp : Z) : string :=
  let tier :=
    if 30 <=? temp then "hot"%string
    else if 15 <=? temp then "mild"%string
    else "cold"%string
  in
  tier.

Example temp_hot : classify 32 = "hot"%string := eq_refl.
Example temp_mild : classify 20 = "mild"%string := eq_refl.
Example temp_cold : classify 5 = "cold"%string := eq_refl.
