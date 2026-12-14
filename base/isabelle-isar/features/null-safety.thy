theory NullSafety
  imports Main
begin

definition findCity :: "string \<Rightarrow> string option" where
  "findCity code = (if code = ''BKY'' then Some ''Berkeley'' else None)"

definition resolveCity :: "string \<Rightarrow> string" where
  "resolveCity code =
    (case findCity code of
       Some city \<Rightarrow> city
     | None \<Rightarrow> ''unknown'')"

lemma "resolveCity ''BKY'' = ''Berkeley'' \<and> resolveCity ''ZZZ'' = ''unknown''"
  by (simp add: resolveCity_def findCity_def)

end
