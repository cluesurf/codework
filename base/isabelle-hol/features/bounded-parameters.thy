theory BoundedParameters
  imports Main "HOL-Library.Char_ord" "HOL-Library.List_Lexorder"
begin

datatype token = Token

definition largest :: "'a::linorder \<Rightarrow> 'a \<Rightarrow> 'a" where
  "largest first second = (if first \<ge> second then first else second)"

(* `largest Token Token` fails static sort checking: token is not of sort linorder. *)
lemma largest_int:
  "largest (7 :: int) 12 = 12"
  by (simp add: largest_def)

lemma largest_string:
  "largest ''apple'' ''pear'' = ''pear''"
  by eval

end
