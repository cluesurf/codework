theory FunctionComposition
  imports Main
begin

definition increment :: "int \<Rightarrow> int" where
  "increment x = x + 1"

definition square :: "int \<Rightarrow> int" where
  "square x = x * x"

definition square_after_inc :: "int \<Rightarrow> int" where
  "square_after_inc = square \<circ> increment"

lemma composed_four:
  "square_after_inc 4 = 25"
  by (simp add: square_after_inc_def square_def increment_def)

value "square_after_inc 4"

end
