(* Build executable targets with an ML Basis manifest (`greet-cli.mlb`) in MLton
   or `sources.cm` in SML/NJ:
     $(SML_LIB)/basis/basis.mlb
     greet-cli.sml
   Invoke: mlton -output greet-cli greet-cli.mlb *)
fun greet (name : string) : string =
  "Hello, " ^ name ^ "!"

val () =
  print (greet "Ada" ^ "\n")
