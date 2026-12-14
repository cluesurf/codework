def leftShift : Int32 := (3 : Int32) <<< 2
def arithRight : Int32 := (-16 : Int32) >>> 2
def logicalRight : UInt32 := (-16 : Int32).toUInt32 >>> 2

theorem shiftResults :
    leftShift = 12 ∧ arithRight = -4 ∧ logicalRight = 1073741820 :=
  ⟨rfl, rfl, rfl⟩
