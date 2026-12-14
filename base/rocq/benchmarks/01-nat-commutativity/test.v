From Bench Require Import code.

Definition two : Unary := Succ (Succ Zero).
Definition three : Unary := Succ (Succ (Succ Zero)).

Example verify_identity : add three Zero = three :=
  add_zero_right three.

Example verify_commutativity : add two three = add three two :=
  add_commutativity two three.

Check add_zero_left.
Check add_zero_right.
Check add_commutativity.
Print Assumptions add_commutativity.
