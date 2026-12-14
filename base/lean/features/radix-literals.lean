def fromBinary : Nat := 0b101010
def fromOctal : Nat := 0o52
def fromHex : Nat := 0x2A

theorem allEqualFortyTwo :
    fromBinary = 42 ∧ fromOctal = 42 ∧ fromHex = 42 :=
  ⟨rfl, rfl, rfl⟩
