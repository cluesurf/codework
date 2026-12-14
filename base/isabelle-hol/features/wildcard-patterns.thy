theory WildcardPatterns
  imports Main
begin

fun middle :: "'a \<times> 'b \<times> 'c \<Rightarrow> 'b" where
  "middle (_, y, _) = y"

lemma middle_examples:
  "middle (1 :: int, 42 :: int, 9 :: int) = 42 \<and>
   middle (''a'', ''b'', ''c'') = ''b''"
  by simp

value "middle (1 :: int, 42 :: int, 9 :: int)"

end
