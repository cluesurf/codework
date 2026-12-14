theory Namespaces
  imports Main
begin

locale csv_ns
begin
  fun format :: "string list \<Rightarrow> string" where
    "format [] = []"
  | "format [x] = x"
  | "format (x # xs) = x @ '','' @ format xs"
end

locale tsv_ns
begin
  fun format :: "string list \<Rightarrow> string" where
    "format [] = []"
  | "format [x] = x"
  | "format (x # xs) = x @ [CHR 0x09] @ format xs"
end

interpretation csv: csv_ns .
interpretation tsv: tsv_ns .

lemma qualified_formats:
  "csv.format [''a'', ''b''] = ''a,b'' \<and>
   tsv.format [''a'', ''b''] = ''a'' @ [CHR 0x09] @ ''b''"
  by simp

end
