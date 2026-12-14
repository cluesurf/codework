datatype account = Account of { id : int }
datatype customer = Customer of { id : int }

fun closeAccount (Account { id }) =
  "closed-" ^ Int.toString id

val closed = closeAccount (Account { id = 1 })

(* closeAccount (Customer { id = 1 }) fails: datatype names are nominal. *)
val () =
  print (closed ^ "\n")
