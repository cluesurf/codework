theory InfixApplication
  imports Main
begin

definition divides :: "int \<Rightarrow> int \<Rightarrow> bool" (infix "divides" 50) where
  "a divides b \<longleftrightarrow> b mod a = 0"

lemma divides_true:
  "3 divides 12"
  by (simp add: divides_def)

lemma divides_false:
  "\<not> (5 divides 12)"
  by (simp add: divides_def)

value "3 divides 12"
value "5 divides 12"

end
