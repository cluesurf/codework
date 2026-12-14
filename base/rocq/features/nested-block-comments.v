Definition active_value : nat :=
  (* Outer block comment disabling legacy calculation:
     (* Inner block comment around an older expression:
        10 + 20 * 3
     *)
     still commented out until the outer closing delimiter *)
  42.

Example active_value_check : active_value = 42 := eq_refl.
