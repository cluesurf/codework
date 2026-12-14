theory SourceToSourceTranspilation
  imports Main
begin

definition greet :: "String.literal \<Rightarrow> String.literal" where
  "greet name = STR ''Hello, '' + name + STR ''!''"

lemma greet_matches:
  "greet (STR ''Ada'') = STR ''Hello, Ada!''"
  by eval

(* Transpile `greet` into readable Haskell source while preserving HOL semantics. *)
export_code greet in Haskell module_name Greeting

end
