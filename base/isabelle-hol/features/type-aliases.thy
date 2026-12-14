theory TypeAliases
  imports Complex_Main
begin

type_synonym point2d = "real \<times> real"

fun manhattan :: "point2d \<Rightarrow> real" where
  "manhattan (x, y) = abs x + abs y"

lemma manhattan_plain_tuple:
  "manhattan (3, 4) = 7"
  by simp

end
