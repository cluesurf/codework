theory Test
  imports Code
begin

definition sample :: "nat list" where
  "sample = [1, 4, 7]"

lemma sample_is_sorted:
  "is_sorted sample"
  by (simp add: sample_def)

lemma verify_insert_sorted:
  "is_sorted (insert_sorted 5 sample)"
  by (rule insert_preserves_sorted[OF sample_is_sorted])

lemma verify_insert_value:
  "insert_sorted 5 sample = [1, 4, 5, 7]"
  by (simp add: sample_def)

lemma verify_insert_member:
  "5 \<in> set (insert_sorted 5 sample)"
  by (simp add: insert_membership)

thm insert_preserves_sorted insert_membership
value "insert_sorted 5 sample"

end
