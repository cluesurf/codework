theory MultiTargetSingleCodebase
  imports Main
begin

definition greet :: "String.literal \<Rightarrow> String.literal" where
  "greet name = STR ''Hello, '' + name + STR ''!''"

lemma greet_ada:
  "greet (STR ''Ada'') = STR ''Hello, Ada!''"
  by eval

(* Export the same verified HOL definition to multiple target ecosystems. *)
export_code greet in SML module_name Greet
export_code greet in Scala module_name Greet
export_code greet in Haskell module_name Greet
export_code greet in OCaml module_name Greet

end
