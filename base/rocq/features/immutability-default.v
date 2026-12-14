(* Bindings in Rocq are immutable by default; state updates return new values. *)
Definition base : nat := 10.
Definition next_value : nat := base + 5.

Record Counter := MkCounter { count : nat }.

Definition increment (c : Counter) : Counter :=
  MkCounter (count c + 1).

Definition final_counter : Counter :=
  increment (increment (MkCounter 0)).

Example immutable_bindings_check :
  base = 10 /\ next_value = 15 /\ count final_counter = 2 :=
  conj eq_refl (conj eq_refl eq_refl).
