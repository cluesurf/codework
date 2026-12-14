theorem proofIrrel {P : Prop} (p1 p2 : P) : p1 = p2 :=
  rfl

theorem sameUnderFunction {P : Prop} (f : P → Nat) (p1 p2 : P) : f p1 = f p2 :=
  rfl
