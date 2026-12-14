-- `motive` acts as a contextual keyword in `match (motive := type)` and as a normal variable.
def contextualDemo (motive : Nat) : Nat :=
  match (motive := ∀ _ : Nat, Nat) motive with
  | n => n * 2

def result : Nat :=
  contextualDemo 5
