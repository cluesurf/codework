theory TermRewriting
  imports Main
begin

datatype peano = Zero | S peano

fun add :: "peano \<Rightarrow> peano \<Rightarrow> peano" where
  "add Zero y = y"
| "add (S x) y = S (add x y)"

lemma "add (S (S Zero)) (S Zero) = S (S (S Zero))"
  by simp

end
