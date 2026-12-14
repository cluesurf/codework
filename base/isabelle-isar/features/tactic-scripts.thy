theory TacticScripts
  imports Main
begin

lemma add_zero: "n + (0 :: nat) = n"
  apply (induct n)
   apply simp
  apply simp
  done

end
