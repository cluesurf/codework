theory DocumentationComments
  imports Main
begin

definition double :: "int \<Rightarrow> int" where
  "double n = 2 * n"

text \<open>
  Computes twice a signed integer input.
  Parameter @{term n}: integer value of type @{typ int}.
  Returns @{term "double n"}, equal to @{term "2 * n"}.
\<close>

lemma double_six:
  "double 6 = 12"
  by (simp add: double_def)

value "double 6"

end
