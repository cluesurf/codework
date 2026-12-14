theory PositivityChecking
  imports Main
begin

(* Strictly positive nested recursion through `list` is accepted by BNF datatypes. *)
datatype tree = Node "tree list"

fun tree_size :: "tree \<Rightarrow> nat" where
  "tree_size (Node children) = 1 + sum_list (map tree_size children)"

(* Rejected by strict positivity checking because function domains are contravariant:
   datatype bad = Wrap "bad \<Rightarrow> bool" *)
lemma sample_tree_size:
  "tree_size (Node [Node [], Node []]) = 3"
  by simp

end
