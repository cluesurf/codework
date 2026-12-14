theory GenericTypes
  imports Main
begin

fun firstOrDefault :: "'a list \<Rightarrow> 'a \<Rightarrow> 'a" where
  "firstOrDefault [] fallback = fallback"
| "firstOrDefault (x # _) _ = x"

lemma "firstOrDefault [10, 20 :: int] 0 = 10"
  by simp

lemma "firstOrDefault ([] :: string list) ''none'' = ''none''"
  by simp

end
