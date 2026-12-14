theory IntegratedBuildSystem
  imports Main
begin

(* Isabelle's integrated build system reads a session ROOT manifest:
     session GreetCli = HOL +
       options [document = false]
       theories IntegratedBuildSystem
   Invoke `isabelle build -D .` to verify theories and emit exported code. *)
definition greet :: "string \<Rightarrow> string" where
  "greet name = ''Hello, '' @ name @ ''!''"

lemma greet_check:
  "greet ''Ada'' = ''Hello, Ada!''"
  by (simp add: greet_def)

export_code greet in SML module_name GreetCli

end
