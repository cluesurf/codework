theory GenericTypes
  imports Main
begin

fun first_or_default :: "'a list \<Rightarrow> 'a \<Rightarrow> 'a" where
  "first_or_default [] fallback = fallback"
| "first_or_default (x # _) _ = x"

lemma first_or_default_examples:
  "first_or_default [10, 20 :: int] 0 = 10 \<and>
   first_or_default [] ''none'' = ''none''"
  by simp

value "first_or_default [10, 20 :: int] 0"
value "first_or_default [] ''none''"

end
