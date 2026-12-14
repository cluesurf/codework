Declare Custom Entry postfix.

Notation "[| e |]" := e (e custom postfix at level 2).
Notation "x" := x (in custom postfix at level 0, x constr at level 0).
Notation "a b +" := (Nat.add a b) (in custom postfix at level 2, left associativity).
Notation "a b *" := (Nat.mul a b) (in custom postfix at level 2, left associativity).

Definition compute_scaled (a b c : nat) : nat :=
  [| a b + c * |].

Example scaled_first : compute_scaled 3 4 5 = 35 := eq_refl.
Example scaled_second : compute_scaled 2 6 3 = 24 := eq_refl.
