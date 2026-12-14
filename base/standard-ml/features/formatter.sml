(* Format Standard ML source deterministically with `smlfmt`:
     smlfmt --force formatter.sml
   Normalizes indentation, spacing, and block alignment automatically. *)
fun greet (name : string) : string =
  let
    val prefix = "Hello, "
  in
    prefix ^ name ^ "!"
  end

val () =
  print (greet "Ada" ^ "\n")
