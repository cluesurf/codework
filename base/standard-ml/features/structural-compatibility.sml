(* Standard ML record types match structurally by field names and types. *)
type product = { label : string, price : int }

val tea : product = { label = "Tea", price = 5 }

val output =
  let
    fun printLabel { label, ... } = "Label is " ^ label
  in
    printLabel tea
  end

val () =
  print (output ^ "\n")
