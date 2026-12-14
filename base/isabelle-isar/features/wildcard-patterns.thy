theory WildcardPatterns
  imports Main
begin

fun middle :: "'a \<times> 'b \<times> 'c \<Rightarrow> 'b" where
  "middle (_, y, _) = y"

lemma "middle (1 :: int, ''center'', True) = ''center''"
  by simp

end
