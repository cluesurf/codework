theory CompileTimeExecution
  imports Main
begin

fun factorial :: "nat \<Rightarrow> nat" where
  "factorial 0 = 1"
| "factorial (Suc n) = Suc n * factorial n"

definition fact_6 :: nat where
  "fact_6 = 720"

(* Replace `factorial 6` at code-generation time with the verified constant 720. *)
lemma fact_6_verified [code_unfold]:
  "factorial 6 = fact_6"
  unfolding fact_6_def by eval

ML \<open>
  fun fact_ml 0 = 1 | fact_ml n = n * fact_ml (n - 1)
  val FACT_6 = fact_ml 6
\<close>

end
