theory CustomPrecedence
  imports Main
begin

definition combine :: "nat \<Rightarrow> nat \<Rightarrow> nat" (infixl "+++" 75) where
  "a +++ b = a * b + 1"

lemma precedence_right:
  "1 + 2 +++ 3 = (8 :: nat)"
  by (simp add: combine_def)

lemma precedence_left:
  "2 +++ 3 + 1 = (8 :: nat)"
  by (simp add: combine_def)

value "1 + 2 +++ 3 :: nat"

end
