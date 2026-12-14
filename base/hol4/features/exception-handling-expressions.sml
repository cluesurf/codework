exception InvalidInteger of string

fun parseStrict (text : string) : int =
  case Int.fromString text of
      SOME n => n
    | NONE => raise (InvalidInteger text)

fun parseOrDefault (text : string, fallback : int) : int =
  parseStrict text handle InvalidInteger _ => fallback

val parsed = parseOrDefault ("42", 0)
val recovered = parseOrDefault ("bad", 0)
val checked = (parsed = 42) andalso (recovered = 0)
