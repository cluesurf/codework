theory RecursiveBindings
  imports Main
begin

fun factorial :: "nat \<Rightarrow> nat" where
  "factorial 0 = 1"
| "factorial (Suc n) = Suc n * factorial n"

lemma factorial_examples:
  "factorial 5 = 120 \<and> factorial 0 = 1"
  by (simp add: eval_nat_numeral)

value "factorial 5"

end
