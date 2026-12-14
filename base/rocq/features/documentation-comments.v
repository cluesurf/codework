(** [double n] multiplies a natural number by two.

    - Parameter [n]: the input natural number.
    - Returns: [2 * n]. *)
Definition double (n : nat) : nat :=
  n * 2.

Example double_six : double 6 = 12 := eq_refl.
