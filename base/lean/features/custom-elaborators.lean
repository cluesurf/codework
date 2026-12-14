import Lean

elab "double_term(" expr:term ")" : term <= expectedType => do
  let kernelTerm ← Lean.Elab.Term.elabTerm expr (some expectedType)
  Lean.Meta.mkAppM ``HAdd.hAdd #[kernelTerm, kernelTerm]

def fortyTwo : Nat := double_term(21)
def fourteen : Nat := double_term(3 + 4)

theorem checkDoubled : fortyTwo = 42 ∧ fourteen = 14 :=
  ⟨rfl, rfl⟩
