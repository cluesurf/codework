theory ExpressionOrientedGrammar
  imports Main
begin

definition parity :: "int \<Rightarrow> string" where
  "parity n =
    (let label = (if even n then ''even'' else ''odd'')
     in label)"

lemma parity_examples:
  "parity 4 = ''even'' \<and> parity 7 = ''odd''"
  by (simp add: parity_def)

value "parity 4"
value "parity 7"

end
