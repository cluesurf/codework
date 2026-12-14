theory PackageManager
  imports Main
begin

(* Register Archive of Formal Proofs packages via `isabelle components -u /path/to/afp/thys`,
   declare the package session in ROOT:
     session "hello-demo" = HOL +
       theories PackageManager
   and build cleanly with `isabelle build -D .`. *)
definition hello_demo :: string where
  "hello_demo = ''Hello from hello-demo!''"

lemma hello_demo_ready:
  "hello_demo = ''Hello from hello-demo!''"
  by (simp add: hello_demo_def)

end
