theory StructuralEquality
  imports Main
begin

datatype tree_node = Node string "int list"

definition first_node :: tree_node where
  "first_node = Node ''a'' [1, 2]"

definition second_node :: tree_node where
  "second_node = Node ''a'' [1, 2]"

definition third_node :: tree_node where
  "third_node = Node ''a'' [1, 3]"

lemma structural_eq_check:
  "(first_node = second_node) \<and> (first_node \<noteq> third_node)"
  by (simp add: first_node_def second_node_def third_node_def)

value "first_node = second_node"

end
