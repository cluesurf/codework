Definition compute_factorial (n : nat) : nat :=
  let factorial :=
    fix loop (k : nat) : nat :=
      match k with
      | 0 => 1
      | S m => k * loop m
      end
  in
  factorial n.

Example fact_five : compute_factorial 5 = 120 := eq_refl.
Example fact_zero : compute_factorial 0 = 1 := eq_refl.
