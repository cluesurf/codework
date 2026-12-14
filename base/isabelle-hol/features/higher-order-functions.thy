theory HigherOrderFunctions
  imports Main
begin

definition apply_twice :: "('a \<Rightarrow> 'a) \<Rightarrow> 'a \<Rightarrow> 'a" where
  "apply_twice f x = f (f x)"

lemma apply_twice_examples:
  "apply_twice (\<lambda>x. x + 3) (4 :: int) = 10 \<and>
   apply_twice (\<lambda>x. x * 2) (3 :: int) = 12"
  by (simp add: apply_twice_def)

value "apply_twice (\<lambda>x. x + 3) (4 :: int)"

end
