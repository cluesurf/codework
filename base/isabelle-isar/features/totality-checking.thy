theory TotalityChecking
  imports Main
begin

fun list_length :: "'a list \<Rightarrow> nat" where
  "list_length [] = 0"
| "list_length (_ # xs) = Suc (list_length xs)"

(* fun proves structural termination and full pattern coverage automatically. *)
lemma "list_length [1, 2, 3 :: int] = 3"
  by simp

end
