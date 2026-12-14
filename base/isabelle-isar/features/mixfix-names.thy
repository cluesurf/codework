theory MixfixNames
  imports Main
begin

no_notation If ("(if (_)/ then (_)/ else (_))" [0, 0, 10] 10)

definition if_then_else :: "bool \<Rightarrow> 'a \<Rightarrow> 'a \<Rightarrow> 'a"
  ("(if (_)/ then (_)/ else (_))" [0, 0, 10] 10) where
  "if_then_else c t e = (case c of True \<Rightarrow> t | False \<Rightarrow> e)"

lemma "(if True then (10 :: int) else 20) = 10"
  by (simp add: if_then_else_def)

end
