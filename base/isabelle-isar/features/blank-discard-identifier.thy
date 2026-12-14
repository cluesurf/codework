theory BlankDiscard
  imports Main
begin

fun secondValue :: "'a \<times> 'b \<Rightarrow> 'b" where
  "secondValue (_, y) = y"

lemma "secondValue (''ignored'', 42 :: int) = 42"
  by simp

end
