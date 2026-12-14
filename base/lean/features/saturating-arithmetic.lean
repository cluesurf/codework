def saturatingAdd (a b : UInt8) : UInt8 :=
  UInt8.ofNat (min (a.toNat + b.toNat) 255)

-- Natural subtraction saturates at zero in Lean, clamping underflow cleanly.
def saturatingSub (a b : UInt8) : UInt8 :=
  UInt8.ofNat (a.toNat - b.toNat)

theorem saturatingResults :
    saturatingAdd 250 20 = 255 ∧ saturatingSub 5 12 = 0 :=
  ⟨rfl, rfl⟩
