module StructuralEquality

data Node = MkNode String (List Int)

Eq Node where
  (MkNode label1 items1) == (MkNode label2 items2) =
    label1 == label2 && items1 == items2

sameNodes : Bool
sameNodes = MkNode "a" [1, 2] == MkNode "a" [1, 2]

differentNodes : Bool
differentNodes = MkNode "a" [1, 2] == MkNode "a" [1, 3]
