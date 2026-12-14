val port = 8080
val nextPort = port + 1

(* Plain val bindings cannot be reassigned:
   port := 9090 fails at compile time because port has type int, not int ref. *)

val () =
  print (Int.toString port ^ " -> " ^ Int.toString nextPort ^ "\n")
