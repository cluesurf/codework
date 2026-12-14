theory LanguageServer
  imports Main
begin

(* Isabelle/PIDE and isabelle vscode_server provide live hover types and go-to-definition. *)
definition greet :: "string \<Rightarrow> string" where
  "greet name = ''Hello, '' @ name @ ''!''"

lemma "greet ''Ada'' = ''Hello, Ada!''"
  by (simp add: greet_def)

end
