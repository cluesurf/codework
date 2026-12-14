theory StaticTyping
  imports Main
begin

definition lineTotal :: "int \<Rightarrow> int \<Rightarrow> int" where
  "lineTotal unitPrice quantity = unitPrice * quantity"

lemma "lineTotal 15 3 = 45"
  by (simp add: lineTotal_def)

end
