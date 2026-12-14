-- `+` has precedence 65; precedence 70 binds `+++` tighter than `+`.
infixl:70 " +++ " => fun (a b : Int) => a * b + 1

def leftExample : Int := 1 + 2 +++ 3
def rightExample : Int := 2 +++ 3 + 1

theorem precCheck : leftExample = 8 ∧ rightExample = 8 :=
  ⟨rfl, rfl⟩
