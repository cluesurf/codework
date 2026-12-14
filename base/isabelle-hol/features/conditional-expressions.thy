theory ConditionalExpressions
  imports Main
begin

definition classify :: "int \<Rightarrow> string" where
  "classify temp =
    (let tier = (if temp \<ge> 30 then ''hot''
                 else if temp \<ge> 15 then ''mild''
                 else ''cold'')
     in tier)"

lemma classify_examples:
  "classify 32 = ''hot'' \<and> classify 20 = ''mild'' \<and> classify 5 = ''cold''"
  by (simp add: classify_def)

value "classify 20"

end
