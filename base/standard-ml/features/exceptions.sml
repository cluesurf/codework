exception NonPositive of int

fun parsePositive text =
  case Int.fromString text of
    SOME n =>
      if n > 0 then n
      else raise NonPositive n
  | NONE => raise NonPositive 0

fun safePositive text =
  parsePositive text handle NonPositive _ => 0

val () =
  print (
    Int.toString (safePositive "12") ^ ", " ^
    Int.toString (safePositive "-4") ^ "\n"
  )
