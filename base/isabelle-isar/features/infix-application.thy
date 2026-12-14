theory InfixApplication
  imports Main
begin

definition divides :: "int \<Rightarrow> int \<Rightarrow> bool" (infixl "divides" 50) where
  "a divides b \<longleftrightarrow> b mod a = 0"

lemma "3 divides 12"
  by (simp add: divides_def)

lemma "\<not> (5 divides 12)"
  by (simp add: divides_def)

end
