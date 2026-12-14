(* Millet (`millet-ls`) provides LSP hover types, diagnostics, and
   go-to-definition for Standard ML projects configured with `millet.toml`.
   Hovering `greet` reports `val greet : string -> string`. *)
fun greet (name : string) : string =
  "Hello, " ^ name ^ "!"

val () =
  print (greet "Ada" ^ "\n")
