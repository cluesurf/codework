theory ProofExtraction
  imports Main
begin

definition max_nat :: "nat \<Rightarrow> nat \<Rightarrow> nat" where
  "max_nat a b = (if a \<ge> b then a else b)"

lemma max_ge_left:
  "max_nat a b \<ge> a"
  by (simp add: max_nat_def)

lemma max_nat_example:
  "max_nat 3 8 = 8"
  by (simp add: max_nat_def)

(* Extracts only the executable definition `max_nat`, erasing all proofs. *)
export_code max_nat in SML
export_code max_nat in Haskell

end
