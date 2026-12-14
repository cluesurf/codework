theory MixfixNames
  imports Main
begin

context
begin

no_notation If ("(if (_)/ then (_)/ else (_))" [0, 0, 10] 10)

fun cond :: "bool \<Rightarrow> 'a \<Rightarrow> 'a \<Rightarrow> 'a" ("if _ then _ else _" [0, 0, 10] 10) where
  "cond True x _ = x"
| "cond False _ y = y"

lemma cond_true:
  "(if True then 10 else 20 :: int) = 10"
  by simp

lemma cond_false:
  "(if False then 10 else 20 :: int) = 20"
  by simp

end

end
