def small : Int8 := 127
def port : UInt16 := 65535
def counter : Int64 := 1000000000000

def int8Bytes : Nat := 1
def uint16Bytes : Nat := 2
def int64Bytes : Nat := 8

theorem widthCheck :
    small.toInt = 127 ∧ port.toNat = 65535 ∧ counter.toInt = 1000000000000 :=
  ⟨rfl, rfl, rfl⟩
