theory Currying
  imports Main
begin

definition multiply :: "int \<Rightarrow> int \<Rightarrow> int" where
  "multiply a b = a * b"

definition double :: "int \<Rightarrow> int" where
  "double = multiply 2"

lemma curried_double:
  "double 9 = 18"
  by (simp add: double_def multiply_def)

value "double 9"

end
