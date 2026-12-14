From Coq Require Import ZArith.
Open Scope Z_scope.

Inductive Vec (A : Type) : nat -> Type :=
| VNil : Vec A 0
| VCons : forall n : nat, A -> Vec A n -> Vec A (S n).

Arguments VNil {A}.
Arguments VCons {A n} _ _.

Definition transport {n m : nat} (eq_len : n = m) (v : Vec Z n) : Vec Z m :=
  match eq_len in (_ = k) return Vec Z k with
  | eq_refl => v
  end.

Definition sample : Vec Z (2 + 1)%nat := VCons 1 (VCons 2 (VCons 3 VNil)).
Definition transported : Vec Z 3%nat := transport (eq_refl : (2 + 1 = 3)%nat) sample.

Theorem transport_refl :
  forall (n : nat) (v : Vec Z n), transport eq_refl v = v.
Proof.
  intros n v. reflexivity.
Qed.
