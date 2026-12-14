theory DocComments
  imports Main
begin

text \<open>
  Doubles an integer value.
  Parameters: @{term n} is the input integer.
  Returns: @{term \<open>2 * n\<close>}.
\<close>
definition double :: "int \<Rightarrow> int" where
  "double n = 2 * n"

lemma "double 6 = 12"
  by (simp add: double_def)

end
