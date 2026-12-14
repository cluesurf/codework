theory Test
  imports Code
begin

definition sample :: "nat list" where
  "sample = [1, 4, 7]"

lemma verify_insert_sorted:
  shows "is_sorted (insert_sorted 5 sample)"
proof -
  have "is_sorted sample" by (simp add: sample_def)
  thus ?thesis by (rule insert_preserves_sorted)
qed

lemma verify_insert_membership:
  shows "5 \<in> set (insert_sorted 5 sample) \<and> 4 \<in> set (insert_sorted 5 sample)"
proof -
  have "set (insert_sorted 5 sample) = insert 5 (set sample)"
    by (rule insert_membership)
  thus ?thesis by (simp add: sample_def)
qed

thm insert_preserves_sorted insert_membership

end
