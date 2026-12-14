theory TacticScripts
  imports Main
begin

fun add_nat :: "nat \<Rightarrow> nat \<Rightarrow> nat" where
  "add_nat 0 m = m"
| "add_nat (Suc n) m = Suc (add_nat n m)"

theorem add_zero:
  "add_nat n 0 = n"
  apply (induction n)
  apply simp
  apply simp
  done

end
