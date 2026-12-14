datatype ('a, 'e) result =
    Ok of 'a
  | Err of 'e

fun parsePort (text : string) : (int, string) result =
  case Int.fromString text of
      NONE => Err "invalid port"
    | SOME port =>
        if port >= 1 andalso port <= 65535 then Ok port
        else Err "out of range"

val okPort = parsePort "8080"
val zeroPort = parsePort "0"
val badPort = parsePort "abc"
val checked =
  (okPort = Ok 8080)
  andalso (zeroPort = Err "out of range")
  andalso (badPort = Err "invalid port")
