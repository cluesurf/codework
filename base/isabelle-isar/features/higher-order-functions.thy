theory HigherOrderFunctions
  imports Main
begin

definition applyTwice :: "('a \<Rightarrow> 'a) \<Rightarrow> 'a \<Rightarrow> 'a" where
  "applyTwice fn value = fn (fn value)"

lemma "applyTwice (\<lambda>x :: int. x + 3) 4 = 10"
  by (simp add: applyTwice_def)

end
