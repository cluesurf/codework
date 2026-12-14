theory PrefixApplication
  imports Main
begin

definition compute_scaled :: "int \<Rightarrow> int \<Rightarrow> int \<Rightarrow> int" where
  "compute_scaled a b c = (*) ((+) a b) c"

lemma compute_scaled_examples:
  "compute_scaled 3 4 5 = 35 \<and> compute_scaled 2 6 3 = 24"
  by (simp add: compute_scaled_def)

value "compute_scaled 3 4 5"
value "compute_scaled 2 6 3"

end
