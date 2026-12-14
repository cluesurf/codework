Notation "'repeat' n 'times' 'do' step 'from' init" :=
  (Nat.iter n step init)
  (at level 200).

Definition after_three : nat :=
  repeat 3 times do (fun total => total + 1) from 0.

Definition after_zero : nat :=
  repeat 0 times do (fun total => total + 1) from 0.

Example repeat_three : after_three = 3 := eq_refl.
Example repeat_zero : after_zero = 0 := eq_refl.
