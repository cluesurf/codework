structure Box (α : Type) where
  value : α

instance [BEq α] : BEq (Box α) where
  beq left right := left.value == right.value

structure Opaque where
  code : Nat

def equalBoxes : Bool := Box.mk 5 == Box.mk 5
def unequalBoxes : Bool := Box.mk 5 == Box.mk 6
-- `Box.mk (Opaque.mk 1) == Box.mk (Opaque.mk 1)` fails: `Opaque` has no `BEq` instance.
