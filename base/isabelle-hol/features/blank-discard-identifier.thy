theory BlankDiscardIdentifier
  imports Main
begin

fun second_value :: "'a \<times> 'b \<Rightarrow> 'b" where
  "second_value (_, y) = y"

lemma second_value_int:
  "second_value (10 :: int, 42 :: int) = 42"
  by simp

lemma second_value_string:
  "second_value (''skip'', ''keep'') = ''keep''"
  by simp

value "second_value (10 :: int, 42 :: int)"

end
