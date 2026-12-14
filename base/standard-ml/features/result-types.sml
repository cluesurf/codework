datatype ('a, 'e) result = Ok of 'a | Err of 'e

fun parsePort text =
  case Int.fromString text of
    NONE => Err "invalid port"
  | SOME port =>
      if port >= 1 andalso port <= 65535 then Ok port
      else Err "out of range"

fun showResult (Ok p) = "Ok(" ^ Int.toString p ^ ")"
  | showResult (Err msg) = "Err(" ^ msg ^ ")"

val () =
  print (
    showResult (parsePort "8080") ^ ", " ^
    showResult (parsePort "0") ^ ", " ^
    showResult (parsePort "abc") ^ "\n"
  )
