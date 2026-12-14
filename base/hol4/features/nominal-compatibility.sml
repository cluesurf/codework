datatype account = Account of int
datatype customer = Customer of int

fun closeAccount (Account id) : string =
  "closed-" ^ Int.toString id

val account = Account 1
val customer = Customer 1
val closed = closeAccount account

(* closeAccount customer is rejected at compile time despite identical fields. *)
val checked = (closed = "closed-1")
