theory Unification
  imports Main
begin

datatype 'a node = Node int 'a

schematic_goal unify_terms:
  "((?x :: int), Node 3 (?y :: int)) = (10, Node ?z 20)"
  by (rule refl)

(* Isabelle unifies ?x = 10, ?z = 3, and ?y = 20 simultaneously. *)
end
