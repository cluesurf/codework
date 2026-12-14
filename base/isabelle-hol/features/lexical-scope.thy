theory LexicalScope
  imports Main
begin

definition base :: int where
  "base = 10"

definition add_base :: "int \<Rightarrow> int" where
  "add_base x = x + base"

definition caller :: int where
  "caller = (let base = (100 :: int) in add_base 5)"

lemma lexical_scope_preserved:
  "caller = 15"
  by (simp add: caller_def add_base_def base_def)

value "caller"

end
