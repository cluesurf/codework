From Coq Require Import ZArith.
Open Scope Z_scope.

Set Ltac Profiling.

Fixpoint fib_iter (n : nat) (a b : Z) : Z :=
  match n with
  | 0%nat => a
  | S k => fib_iter k b (a + b)
  end.

Definition fib (n : nat) : Z := fib_iter n 0 1.

Theorem fib_30_value : fib 30 = 832040.
Proof.
  vm_compute. reflexivity.
Qed.

Show Ltac Profile.
