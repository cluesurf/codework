exception ParseError

fun parseStrict text =
  case Int.fromString text of
    SOME n => n
  | NONE => raise ParseError

fun parseOrDefault (text, fallback) =
  parseStrict text handle ParseError => fallback

val () =
  print (
    Int.toString (parseOrDefault ("42", 0)) ^ ", " ^
    Int.toString (parseOrDefault ("bad", 0)) ^ "\n"
  )
