Module Type CounterSig.
  Parameter t : Type.
  Parameter zero : t.
  Parameter inc : t -> t.
  Parameter value : t -> nat.
  Axiom value_zero : value zero = 0.
  Axiom value_inc : forall c, value (inc c) = S (value c).
End CounterSig.

Module Counter : CounterSig.
  Definition t : Type := nat.
  Definition zero : t := 0.
  Definition inc (c : t) : t := S c.
  Definition value (c : t) : nat := c.
  Definition reset (_ : t) : t := 0.
  Lemma value_zero : value zero = 0. Proof. reflexivity. Qed.
  Lemma value_inc : forall c, value (inc c) = S (value c). Proof. reflexivity. Qed.
End Counter.

Lemma inc_gives_one : Counter.value (Counter.inc Counter.zero) = 1.
Proof. rewrite Counter.value_inc, Counter.value_zero. reflexivity. Qed.

Fail Check Counter.reset.
