theory TermRewriting
  imports Main
begin

datatype peano = Zero | S peano

fun add :: "peano \<Rightarrow> peano \<Rightarrow> peano" where
  add_zero: "add Zero y = y"
| add_succ: "add (S x) y = S (add x y)"

lemma normalize_two_plus_one:
  "add (S (S Zero)) (S Zero) = S (S (S Zero))"
  by (simp only: add_zero add_succ)

lemma normalize_zero_plus_one:
  "add Zero (S Zero) = S Zero"
  by (simp only: add_zero)

value "add (S (S Zero)) (S Zero)"

end
