def letter : Char := 'A'
def omega : Char := 'Ω'

def letterCodePoint : Nat := letter.toNat
def omegaCodePoint : Nat := omega.toNat

theorem codePoints : letterCodePoint = 65 ∧ omegaCodePoint = 937 :=
  ⟨rfl, rfl⟩
