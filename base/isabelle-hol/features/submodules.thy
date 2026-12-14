theory Submodules
  imports Main
begin

locale math
begin

definition square :: "int \<Rightarrow> int" where
  "square x = x * x"

end

interpretation math: math .

(* `experiment` nests an isolated test submodule whose facts stay local and
   do not leak when this theory is imported elsewhere. *)
experiment
begin

lemma square_five_test:
  "math.square 5 = 25"
  by (simp add: math.square_def)

lemma square_nonneg_test:
  "math.square x \<ge> 0"
  by (simp add: math.square_def)

end

end
