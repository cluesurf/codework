exception NonPositive of string

fun parsePositive (text : string) : int =
  case Int.fromString text of
      SOME n =>
        if n > 0 then n
        else raise (NonPositive text)
    | NONE => raise (NonPositive text)

fun safePositive (text : string) : int =
  parsePositive text handle NonPositive _ => 0

val valid = safePositive "12"
val fallback = safePositive "-4"
val checked = (valid = 12) andalso (fallback = 0)
