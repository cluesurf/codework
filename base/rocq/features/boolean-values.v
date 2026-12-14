Definition is_ready : bool := true.
Definition has_error : bool := false.

Example ready_and_ok : andb is_ready (negb has_error) = true := eq_refl.
Example not_ready_or_err : orb (negb is_ready) has_error = false := eq_refl.
Example false_or_cmp : orb false (Nat.ltb 5 3) = false := eq_refl.

(* Integers cannot be used implicitly where a boolean is required. *)
Fail Check (andb 1 true).
