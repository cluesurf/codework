theory Tuples
  imports Main
begin

definition pioneer :: "string \<times> nat" where
  "pioneer = (''Ada'', 1843)"

lemma tuple_access:
  "fst pioneer = ''Ada'' \<and> snd pioneer = 1843"
  by (simp add: pioneer_def)

value "fst pioneer"
value "snd pioneer"

end
