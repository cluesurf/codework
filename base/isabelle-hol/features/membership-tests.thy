theory MembershipTests
  imports Main
begin

definition allowed_roles :: "string set" where
  "allowed_roles = set [''admin'', ''editor'', ''viewer'']"

definition is_allowed_role :: "string \<Rightarrow> bool" where
  "is_allowed_role role \<longleftrightarrow> role \<in> allowed_roles"

lemma role_membership_examples:
  "is_allowed_role ''editor'' \<and> \<not> is_allowed_role ''guest''"
  by (simp add: is_allowed_role_def allowed_roles_def)

value "is_allowed_role ''editor''"

end
