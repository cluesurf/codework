theory ZeroAmbientIOPurity
  imports Main
begin

fun trimSpaces :: "string \<Rightarrow> string" where
  "trimSpaces [] = []"
| "trimSpaces (c # cs) = (if c = CHR '' '' then trimSpaces cs else c # cs)"

definition normalize_name :: "string \<Rightarrow> string" where
  "normalize_name s = rev (trimSpaces (rev (trimSpaces s)))"

(* Isabelle/HOL has no ambient clock, filesystem, or environment primitives. *)
lemma "normalize_name '' Ada '' = ''Ada''"
  by (simp add: normalize_name_def)

end
