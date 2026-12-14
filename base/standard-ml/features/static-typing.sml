fun lineTotal (unitPrice : int, quantity : int) : int =
  unitPrice * quantity

val total = lineTotal (15, 3)

(* lineTotal ("15", 3) is rejected statically at compile time. *)
val () =
  print (Int.toString total ^ "\n")
