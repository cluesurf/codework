theory Tuples
  imports Main
begin

definition pioneer :: "string \<times> nat" where
  "pioneer = (''Ada'', 1843)"

definition pioneerName :: string where
  "pioneerName = fst pioneer"

definition pioneerYear :: nat where
  "pioneerYear = snd pioneer"

lemma "pioneerName = ''Ada'' \<and> pioneerYear = 1843"
  by (simp add: pioneerName_def pioneerYear_def pioneer_def)

end
