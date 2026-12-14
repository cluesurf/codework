theory Unification
  imports Main
begin

datatype 'a node_t = Node 'a 'a
datatype ('a, 'b) pair_t = Pair 'a 'b

(* Schematic variables ?x, ?y, ?z are solved simultaneously by Pure unification. *)
schematic_goal unify_nested:
  "Pair ?x (Node (3 :: nat) ?y) = Pair 10 (Node ?z 20)"
  by (rule refl)

lemma mismatch_fails:
  "Pair (1 :: nat) (2 :: nat) \<noteq> Pair 1 3"
  by simp

end
