theory PureFunctions
  imports Main
begin

definition square_sum :: "int \<Rightarrow> int \<Rightarrow> int" where
  "square_sum a b = a * a + b * b"

(* HOL contains no console I/O or mutable state primitives, enforcing
   referential transparency across every function definition. *)
lemma square_sum_value:
  "square_sum 3 4 = 25"
  by (simp add: square_sum_def)

lemma square_sum_pure:
  "a = a' \<Longrightarrow> b = b' \<Longrightarrow> square_sum a b = square_sum a' b'"
  by simp

end
