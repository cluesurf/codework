fun lineTotal (unitPrice : int, quantity : int) : int =
  unitPrice * quantity

val total : int = lineTotal (15, 3)

(* Passing a mismatched type such as lineTotal ("15", 3) is rejected statically. *)
val checked = (total = 45)
