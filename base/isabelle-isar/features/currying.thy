theory Currying
  imports Main
begin

definition multiply :: "int \<Rightarrow> int \<Rightarrow> int" where
  "multiply a b = a * b"

definition double :: "int \<Rightarrow> int" where
  "double = multiply 2"

lemma "double 9 = 18"
  by (simp add: double_def multiply_def)

end
