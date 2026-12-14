(* Transpile typed Standard ML into JavaScript with SMLtoJs (MLKit backend):
     smltojs source-to-source-transpilation.sml
   Or emit portable C source via `mlton -codegen c -keep g`. *)
fun greet (name : string) : string =
  "Hello, " ^ name ^ "!"

val () =
  print (greet "Ada" ^ "\n")
