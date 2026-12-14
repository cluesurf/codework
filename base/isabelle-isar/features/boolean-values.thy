theory BooleanValues
  imports Main
begin

definition isReady :: bool where "isReady = True"
definition hasError :: bool where "hasError = False"

(* Using 1 :: int where bool is expected is a static type error. *)
lemma "(isReady \<and> \<not> hasError) = True"
  by (simp add: isReady_def hasError_def)

lemma "(\<not> isReady \<or> hasError) = False"
  by (simp add: isReady_def hasError_def)

end
