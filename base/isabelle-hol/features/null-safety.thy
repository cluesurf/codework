theory NullSafety
  imports Main
begin

definition find_city :: "string \<Rightarrow> string option" where
  "find_city code = (if code = ''BKY'' then Some ''Berkeley'' else None)"

definition city_or_unknown :: "string \<Rightarrow> string" where
  "city_or_unknown code =
    (case find_city code of
      Some city \<Rightarrow> city
    | None \<Rightarrow> ''unknown'')"

lemma city_lookup_safe:
  "city_or_unknown ''BKY'' = ''Berkeley'' \<and>
   city_or_unknown ''ZZZ'' = ''unknown''"
  by (simp add: city_or_unknown_def find_city_def)

value "city_or_unknown ''BKY''"

end
