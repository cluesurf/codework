(* Compile with MLton FFI enabled:
     mlton -default-ann 'allowFFI true' foreign-function-declarations.sml *)
val cAbs = _import "abs" : Int32.int -> Int32.int;

val fromNeg = cAbs ~42
val fromPos = cAbs 17

val () =
  print (Int32.toString fromNeg ^ ", " ^ Int32.toString fromPos ^ "\n")
