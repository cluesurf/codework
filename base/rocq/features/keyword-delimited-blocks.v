From Coq Require Import ZArith String.
Open Scope Z_scope.

Section SignClassification.

  Definition classify_sign (n : Z) : string :=
    match Z.compare n 0 with
    | Gt => "positive"%string
    | Lt => "negative"%string
    | Eq => "zero"%string
    end.

End SignClassification.

Example sign_pos : classify_sign 5 = "positive"%string := eq_refl.
Example sign_neg : classify_sign (-2) = "negative"%string := eq_refl.
Example sign_zero : classify_sign 0 = "zero"%string := eq_refl.
