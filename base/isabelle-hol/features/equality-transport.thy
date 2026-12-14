theory EqualityTransport
  imports Main
begin

definition is_vec :: "nat \<Rightarrow> int list \<Rightarrow> bool" where
  "is_vec n v \<longleftrightarrow> length v = n"

lemma transport_vec:
  assumes eq: "n = m"
  assumes valid: "is_vec n v"
  shows "is_vec m v"
  by (rule subst[where P = "\<lambda>k. is_vec k v", OF eq valid])

lemma sample_transport:
  assumes "is_vec (2 + 1) [10, 20, 30]"
  shows "is_vec 3 [10, 20, 30]"
  by (rule transport_vec[OF _ assms]) simp

lemma transport_refl:
  "is_vec n v \<Longrightarrow> is_vec n v"
  by (rule transport_vec[OF refl])

end
