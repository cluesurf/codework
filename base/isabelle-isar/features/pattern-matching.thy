theory PatternMatching
  imports Main
begin

definition classifyScore :: "nat \<Rightarrow> string" where
  "classifyScore score =
    (case score of
       100 \<Rightarrow> ''perfect''
     | n \<Rightarrow> if n \<ge> 80 \<and> n \<le> 99 then ''strong''
             else if n \<ge> 60 \<and> n \<le> 79 then ''passing''
             else ''retry'')"

lemma "classifyScore 100 = ''perfect'' \<and> classifyScore 88 = ''strong''
     \<and> classifyScore 65 = ''passing'' \<and> classifyScore 42 = ''retry''"
  by (simp add: classifyScore_def)

end
