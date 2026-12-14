Definition make_adder (step : nat) : nat -> nat :=
  fun x => x + step.

Definition add_five : nat -> nat := make_adder 5.

Example adder_seven : add_five 7 = 12 := eq_refl.
Example adder_thirteen : make_adder 10 3 = 13 := eq_refl.
