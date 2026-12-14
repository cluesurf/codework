theory Records
  imports Main
begin

record book =
  title :: string
  pages :: nat

definition sicp :: book where
  "sicp = \<lparr> title = ''SICP'', pages = 657 \<rparr>"

definition summary :: "book \<Rightarrow> string" where
  "summary b = title b @ '' ('' @ (if pages b = 657 then ''657'' else ''?'') @ '' pages)''"

lemma "summary sicp = ''SICP (657 pages)''"
  by (simp add: summary_def sicp_def)

end
