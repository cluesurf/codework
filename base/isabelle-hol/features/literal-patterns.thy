theory LiteralPatterns
  imports Main
begin

function http_label :: "nat \<Rightarrow> string" where
  "code = 200 \<Longrightarrow> http_label code = ''ok''"
| "code = 404 \<Longrightarrow> http_label code = ''not_found''"
| "code = 500 \<Longrightarrow> http_label code = ''server_error''"
| "code \<noteq> 200 \<Longrightarrow> code \<noteq> 404 \<Longrightarrow> code \<noteq> 500 \<Longrightarrow> http_label code = ''other''"
  by auto
termination by lexicographic_order

lemma http_label_examples:
  "http_label 200 = ''ok'' \<and>
   http_label 404 = ''not_found'' \<and>
   http_label 418 = ''other''"
  by simp

value "http_label 404"

end
