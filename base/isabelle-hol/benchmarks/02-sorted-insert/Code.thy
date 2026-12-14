theory Code
  imports Main
begin

fun is_sorted :: "nat list \<Rightarrow> bool" where
  "is_sorted [] = True"
| "is_sorted [_] = True"
| "is_sorted (x # y # rest) = (x \<le> y \<and> is_sorted (y # rest))"

fun insert_sorted :: "nat \<Rightarrow> nat list \<Rightarrow> nat list" where
  "insert_sorted x [] = [x]"
| "insert_sorted x (head # tail) =
    (if x \<le> head then x # head # tail else head # insert_sorted x tail)"

theorem insert_preserves_sorted:
  "is_sorted xs \<Longrightarrow> is_sorted (insert_sorted x xs)"
  by (induction xs rule: is_sorted.induct) auto

theorem insert_membership:
  "set (insert_sorted x xs) = insert x (set xs)"
  by (induction xs) auto

end
