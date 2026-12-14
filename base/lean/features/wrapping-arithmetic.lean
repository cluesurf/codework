-- Fixed-width `UInt8` arithmetic wraps modulo 256 without trapping.
def wrappingAdd (a b : UInt8) : UInt8 := a + b
def wrappingSub (a b : UInt8) : UInt8 := a - b

theorem wrappingResults :
    wrappingAdd 250 10 = 4 ∧ wrappingSub 2 5 = 253 :=
  ⟨rfl, rfl⟩
