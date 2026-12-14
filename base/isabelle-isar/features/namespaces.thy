theory Namespaces
  imports Main
begin

locale csv begin
  definition format :: "string \<Rightarrow> string" where
    "format x = x @ '',''"
end

locale tsv begin
  definition format :: "string \<Rightarrow> string" where
    "format x = x @ [CHR 0x09]"
end

lemma "csv.format ''ok'' = ''ok,'' \<and> tsv.format ''ok'' = ''ok'' @ [CHR 0x09]"
  by (simp add: csv.format_def tsv.format_def)

end
