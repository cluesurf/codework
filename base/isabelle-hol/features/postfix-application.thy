theory PostfixApplication
  imports Main
begin

definition add_post :: "int \<times> int \<Rightarrow> int" ("_ plus" [1000] 999) where
  "p plus = fst p + snd p"

definition mul_post :: "int \<times> int \<Rightarrow> int" ("_ times" [1000] 999) where
  "p times = fst p * snd p"

definition compute_scaled :: "int \<Rightarrow> int \<Rightarrow> int \<Rightarrow> int" where
  "compute_scaled a b c = ((a, b) plus, c) times"

lemma compute_scaled_examples:
  "compute_scaled 3 4 5 = 35 \<and> compute_scaled 2 6 3 = 24"
  by (simp add: compute_scaled_def add_post_def mul_post_def)

value "compute_scaled 3 4 5"

end
