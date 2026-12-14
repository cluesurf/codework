theory ZeroAmbientIOPurity
  imports Main
begin

definition to_lower_char :: "char \<Rightarrow> char" where
  "to_lower_char c =
    (let code = (of_char c :: nat)
     in if code \<ge> of_char (CHR ''A'') \<and> code \<le> of_char (CHR ''Z'')
        then char_of (code + 32)
        else c)"

definition trim_spaces :: "string \<Rightarrow> string" where
  "trim_spaces s =
    rev (dropWhile (\<lambda>c. c = CHR '' '') (rev (dropWhile (\<lambda>c. c = CHR '' '') s)))"

(* HOL exposes no clock, filesystem, or environment primitives; every function is pure. *)
definition normalize_name :: "string \<Rightarrow> string" where
  "normalize_name s = map to_lower_char (trim_spaces s)"

lemma normalize_ada:
  "normalize_name '' Ada '' = ''ada''"
  by eval

end
