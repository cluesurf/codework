theory NativeCompilation
  imports Main
begin

(* Workaround: extract verified HOL definitions to SML, OCaml, or Haskell and
   compile the generated source natively with `polyc`, `ocamlopt`, or `ghc`. *)
definition greeting :: "String.literal" where
  "greeting = STR ''Hello, Ada!''"

lemma greeting_check:
  "greeting = STR ''Hello, Ada!''"
  by (simp add: greeting_def)

(* Emit SML source; link with `fun main () = print (Hello.greeting ^ "\n")`
   and compile to a standalone binary with `polyc -o hello main.sml`. *)
export_code greeting in SML module_name Hello

end
