def maskA : UInt8 := 0b1100
def maskB : UInt8 := 0b1010

def bitAnd : UInt8 := maskA &&& maskB
def bitOr : UInt8 := maskA ||| maskB
def bitXor : UInt8 := maskA ^^^ maskB
def bitNot4 : UInt8 := (~~~maskA) &&& 0b1111

theorem bitwiseResults :
    bitAnd = 8 ∧ bitOr = 14 ∧ bitXor = 6 ∧ bitNot4 = 3 :=
  ⟨rfl, rfl, rfl, rfl⟩
