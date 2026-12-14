Module Math.
  Definition square (x : nat) : nat := x * x.

  Module Test.
    Example square_five : square 5 = 25 := eq_refl.
    Example square_zero : square 0 = 0 := eq_refl.
  End Test.
End Math.

Example call_parent : Math.square 5 = 25 := eq_refl.
Check Math.Test.square_five.
