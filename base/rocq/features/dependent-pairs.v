From Coq Require Import List ZArith.
Import ListNotations.
Open Scope Z_scope.

Inductive Vec (A : Type) : nat -> Type :=
| VNil : Vec A 0
| VCons : forall n : nat, A -> Vec A n -> Vec A (S n).

Arguments VNil {A}.
Arguments VCons {A n} _ _.

Fixpoint filter_pos (xs : list Z) : { n : nat & Vec Z n } :=
  match xs with
  | nil => existT _ 0%nat VNil
  | x :: rest =>
      let '(existT _ k tail) := filter_pos rest in
      if 0 <? x then existT _ (S k) (VCons x tail)
      else existT _ k tail
  end.

Example pos_two :
  filter_pos [-1; 4; 0; 7] = existT _ 2%nat (VCons 4 (VCons 7 VNil)) := eq_refl.
Example pos_none :
  filter_pos [-3] = existT _ 0%nat VNil := eq_refl.
