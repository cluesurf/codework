theory LexicalScope
  imports Main
begin

definition base :: int where
  "base = 10"

definition addBase :: "int \<Rightarrow> int" where
  "addBase x = x + base"

definition caller :: int where
  "caller = (let base = (100 :: int) in addBase 5)"

lemma "caller = 15"
  by (simp add: caller_def addBase_def base_def)

end
