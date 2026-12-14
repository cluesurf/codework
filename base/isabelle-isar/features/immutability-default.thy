theory ImmutabilityDefault
  imports Main
begin

definition derivedValues :: "int \<times> nat" where
  "derivedValues =
    (let base = (10 :: int);
         next = base + 5;
         counter0 = (0 :: nat);
         counter1 = counter0 + 1;
         counter2 = counter1 + 1
     in (next, counter2))"

lemma "derivedValues = (15, 2)"
  by (simp add: derivedValues_def)

end
