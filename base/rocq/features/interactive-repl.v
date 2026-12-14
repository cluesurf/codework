(* Interactive session in `coqtop` / `rocq repl`:
     Coq < Definition x : nat := 21.
     Coq < Compute (x * 2).
          = 42 : nat *)
Definition x : nat := 21.

Compute (x * 2).

Example repl_result : x * 2 = 42 := eq_refl.
