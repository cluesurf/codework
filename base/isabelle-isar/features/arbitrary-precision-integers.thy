theory ArbitraryPrecisionIntegers
  imports Main
begin

fun factorial :: "nat \<Rightarrow> nat" where
  "factorial 0 = 1"
| "factorial (Suc n) = Suc n * factorial n"

value "(2 :: int) ^ 100"
value "factorial 30"

end
