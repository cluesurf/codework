theory PersistentCollections
  imports Main
begin

definition derive_version :: "int list \<Rightarrow> int \<Rightarrow> int list \<times> int list" where
  "derive_version base x =
    (let updated = base @ [x]
     in (base, updated))"

lemma persistent_unchanged:
  "derive_version [1, 2, 3] 4 = ([1, 2, 3], [1, 2, 3, 4])"
  by (simp add: derive_version_def)

value "derive_version [1, 2, 3] 4"

end
