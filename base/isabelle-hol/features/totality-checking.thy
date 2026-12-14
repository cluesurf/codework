theory TotalityChecking
  imports Main
begin

primrec list_len :: "'a list \<Rightarrow> nat" where
  "list_len [] = 0"
| "list_len (_ # xs) = Suc (list_len xs)"

lemma list_len_three:
  "list_len [1, 2, 3 :: int] = 3"
  by simp

lemma list_len_matches_length:
  "list_len xs = length xs"
  by (induction xs) simp_all

end
