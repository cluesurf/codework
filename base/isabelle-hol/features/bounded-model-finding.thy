theory BoundedModelFinding
  imports Main
begin

typedecl node

(* Nitpick searches finite models up to scope 4 and reports a cyclic witness
   violating acyclicity, then `oops` discards the falsified conjecture. *)
lemma acyclic_false_in_general:
  fixes edge :: "(node \<times> node) set"
  shows "\<forall>n. (n, n) \<notin> edge\<^sup>+"
  nitpick [card node = 1..4, expect = genuine]
  oops

(* Adding an explicit irreflexivity fact rules out cycles across all scopes. *)
lemma acyclic_when_constrained:
  fixes edge :: "(node \<times> node) set"
  assumes no_cycles: "\<forall>n. (n, n) \<notin> edge\<^sup>+"
  shows "\<not> (\<exists>n. (n, n) \<in> edge\<^sup>+)"
  using no_cycles by blast

end
