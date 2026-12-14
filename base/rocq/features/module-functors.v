Module Type STEP.
  Parameter delta : nat.
End STEP.

Module MakeCounter (S : STEP).
  Definition increment (n : nat) : nat := n + S.delta.
End MakeCounter.

Module StepFive <: STEP.
  Definition delta : nat := 5.
End StepFive.

Module CounterByFive := MakeCounter StepFive.

Example inc_by_five : CounterByFive.increment 10 = 15 := eq_refl.
