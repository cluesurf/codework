val isReady : bool = true
val hasError : bool = false

val ok = isReady andalso not hasError
val blocked = not isReady orelse hasError
val comparison = false orelse (3 > 5)

(* Integers cannot be used as booleans: `if 1 then ...` fails type checking. *)
val () =
  print (
    Bool.toString ok ^ ", " ^
    Bool.toString blocked ^ ", " ^
    Bool.toString comparison ^ "\n"
  )
