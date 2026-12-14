Fixpoint factorial (n : nat) : nat :=
  match n with
  | 0 => 1
  | S k => n * factorial k
  end.

(* Reduce `factorial 6` at compile time and embed the resulting constant `720`. *)
Definition fact_6 : nat :=
  ltac:(let v := eval cbv in (factorial 6) in exact v).

Example fact_6_const : fact_6 = 720 := eq_refl.
