theory StructuralEquality
  imports Main
begin

datatype node = Node string "int list"

definition leftNode :: node where
  "leftNode = Node ''a'' [1, 2]"

definition rightNode :: node where
  "rightNode = Node ''a'' [1, 2]"

lemma "leftNode = rightNode"
  by (simp add: leftNode_def rightNode_def)

end
