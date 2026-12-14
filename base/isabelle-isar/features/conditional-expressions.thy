theory ConditionalExpressions
  imports Main
begin

definition classifyTemp :: "int \<Rightarrow> string" where
  "classifyTemp temp =
    (let tier = (if temp \<ge> 30 then ''hot''
                 else if temp \<ge> 15 then ''mild''
                 else ''cold'')
     in tier)"

lemma "classifyTemp 32 = ''hot'' \<and> classifyTemp 20 = ''mild'' \<and> classifyTemp 5 = ''cold''"
  by (simp add: classifyTemp_def)

end
