Definition apply_twice (fn : nat -> nat) (value : nat) : nat :=
  fn (fn value).

Example twice_add_three : apply_twice (fun x => x + 3) 4 = 10 := eq_refl.
Example twice_double : apply_twice (fun x => x * 2) 3 = 12 := eq_refl.
