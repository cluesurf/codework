theory BoundedModelFinding
  imports Main
begin

(* Nitpick searches finite models up to cardinality 4 and finds a cyclic counterexample. *)
lemma acyclic_check:
  fixes next_edge :: "'node \<Rightarrow> 'node \<Rightarrow> bool"
  shows "\<forall>n. \<not> next_edge\<^sup>+\<^sup>+ n n"
  nitpick [card = 1..4, expect = genuine]
  oops

end
