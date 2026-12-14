theory BoundedParameters
  imports Main
begin

definition largest :: "'a::linorder \<Rightarrow> 'a \<Rightarrow> 'a" where
  "largest first second = (if first \<ge> second then first else second)"

datatype token = Token

(* Calling largest on token is rejected because token is not an instance of linorder. *)
lemma "largest (7 :: int) 12 = 12"
  by (simp add: largest_def)

lemma "largest (STR ''apple'') (STR ''pear'') = STR ''pear''"
  by (simp add: largest_def)

end
