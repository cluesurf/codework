theory ArbitraryPrecisionIntegers
  imports Main
begin

fun factorial :: "nat \<Rightarrow> nat" where
  "factorial 0 = 1"
| "factorial (Suc n) = Suc n * factorial n"

lemma power_two_100:
  "(2 :: int) ^ 100 = 1267650600228229401496703205376"
  by eval

lemma factorial_30:
  "factorial 30 = 265252859812191058636308480000000"
  by eval

end
