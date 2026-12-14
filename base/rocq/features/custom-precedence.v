(* `+` binds at level 50; a lower level number (40) gives `+++` higher precedence. *)
Definition combine (a b : nat) : nat := a * b + 1.

Infix "+++" := combine (at level 40, left associativity).

Definition left_example : nat := 1 + 2 +++ 3.
Definition right_example : nat := 2 +++ 3 + 1.

Example precedence_left : left_example = 8 := eq_refl.
Example precedence_right : right_example = 8 := eq_refl.
