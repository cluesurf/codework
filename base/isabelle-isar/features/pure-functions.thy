theory PureFunctions
  imports Main
begin

definition squareSum :: "int \<Rightarrow> int \<Rightarrow> int" where
  "squareSum a b = a * a + b * b"

(* HOL functions are purely mathematical; console I/O and mutable state do not exist. *)
lemma "squareSum 3 4 = 25"
  by (simp add: squareSum_def)

end
