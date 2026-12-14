theory LanguageServer
  imports Main
begin

(* Isabelle's built-in PIDE/LSP server (`isabelle vscode_server`) reports live
   hover types (`greet :: string => string`) and go-to-definition spans. *)
definition greet :: "string \<Rightarrow> string" where
  "greet name = ''Hello, '' @ name @ ''!''"

lemma greet_ada:
  "greet ''Ada'' = ''Hello, Ada!''"
  by (simp add: greet_def)

term greet

end
