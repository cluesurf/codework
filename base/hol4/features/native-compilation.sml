(* Compile ahead-of-time via Poly/ML (`polyc -o hello native-compilation.sml`)
   or MLton to produce a standalone native executable with no interpreter. *)
fun greet (name : string) : string =
  "Hello, " ^ name ^ "!"

fun main () : unit =
  print (greet "Ada" ^ "\n")
