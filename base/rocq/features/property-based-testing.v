From Coq Require Import List ZArith.
Import ListNotations.
Open Scope Z_scope.

(* Deterministic 100-trial check mirroring QuickChick property testing. *)
Fixpoint gen_list (len : nat) (seed : Z) : list Z :=
  match len with
  | 0%nat => nil
  | S k => ((seed * 31 + Z.of_nat k * 17) mod 50 - 25) :: gen_list k (seed + 7)
  end.

Fixpoint z_list_eqb (xs ys : list Z) : bool :=
  match xs, ys with
  | nil, nil => true
  | x :: xt, y :: yt => andb (Z.eqb x y) (z_list_eqb xt yt)
  | _, _ => false
  end.

Definition reverse_involutive (xs : list Z) : bool :=
  z_list_eqb (rev (rev xs)) xs.

Fixpoint run_trials (remaining : nat) : nat :=
  match remaining with
  | 0%nat => 0%nat
  | S k =>
      let sample := gen_list (Nat.modulo k 8) (Z.of_nat k) in
      (if reverse_involutive sample then 1%nat else 0%nat) + run_trials k
  end.

Example all_hundred_pass : run_trials 100 = 100%nat.
Proof. vm_compute. reflexivity. Qed.
