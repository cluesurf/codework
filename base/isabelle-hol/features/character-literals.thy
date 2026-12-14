theory CharacterLiterals
  imports Main
begin

(* HOL.String provides the distinct 8-bit char type with CHR literals. *)
definition letter :: char where
  "letter = CHR ''A''"

definition code_point :: "char \<Rightarrow> nat" where
  "code_point c = of_char c"

(* Unicode scalar values beyond 8-bit ASCII use a dedicated scalar wrapper. *)
datatype unicode_char = UChar nat

definition omega :: unicode_char where
  "omega = UChar 937"

definition unicode_code_point :: "unicode_char \<Rightarrow> nat" where
  "unicode_code_point (UChar n) = n"

lemma character_code_points:
  "code_point letter = 65 \<and> unicode_code_point omega = 937"
  by (simp add: letter_def code_point_def omega_def unicode_code_point_def)

end
