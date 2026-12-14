(* Compile directly to a standalone native binary with MLton:
     mlton -output hello native-compilation.sml
     ./hello *)
fun greet (name : string) : string =
  "Hello, " ^ name ^ "!"

val () =
  print (greet "Ada" ^ "\n")
