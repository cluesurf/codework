theory LetPolymorphism
  imports Main
begin

lemma let_poly_pair:
  shows "\<exists>p :: int \<times> string. p = (42, ''ok'')"
proof -
  let ?id = "\<lambda>x. x"
  have "(?id (42 :: int), ?id ''ok'') = (42, ''ok'')"
    by simp
  thus ?thesis by blast
qed

end
