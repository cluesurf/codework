theory FirstClassFunctions
  imports Main
begin

definition add_one :: "int \<Rightarrow> int" where
  "add_one x = x + 1"

definition square :: "int \<Rightarrow> int" where
  "square x = x * x"

definition apply_all :: "('a \<Rightarrow> 'a) list \<Rightarrow> 'a \<Rightarrow> 'a" where
  "apply_all fs x = fold (\<lambda>f acc. f acc) fs x"

lemma apply_pipeline:
  "apply_all [add_one, square] 3 = 16"
  by (simp add: apply_all_def add_one_def square_def)

value "apply_all [add_one, square] 3"

end
