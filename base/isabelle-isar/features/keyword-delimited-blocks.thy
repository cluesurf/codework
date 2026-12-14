theory ClassifySign
  imports Main
begin

definition classifySign :: "int \<Rightarrow> string" where
  "classifySign n =
    (if n > 0 then ''positive''
     else if n < 0 then ''negative''
     else ''zero'')"

lemma "classifySign 5 = ''positive'' \<and> classifySign (-2) = ''negative'' \<and> classifySign 0 = ''zero''"
  by (simp add: classifySign_def)

end
