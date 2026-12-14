theory KeywordDelimitedBlocks
  imports Main
begin

context
begin

definition classify_sign :: "int \<Rightarrow> string" where
  "classify_sign n =
    (if n > 0 then ''positive''
     else if n < 0 then ''negative''
     else ''zero'')"

lemma classify_sign_cases:
  "classify_sign 5 = ''positive'' \<and>
   classify_sign (-2) = ''negative'' \<and>
   classify_sign 0 = ''zero''"
proof -
  show ?thesis
    by (simp add: classify_sign_def)
qed

end

end
