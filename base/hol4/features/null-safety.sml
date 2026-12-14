fun findCity (code : string) : string option =
  case code of
      "BKY" => SOME "Berkeley"
    | _ => NONE

fun cityOrUnknown (code : string) : string =
  case findCity code of
      SOME city => city
    | NONE => "unknown"

val known = cityOrUnknown "BKY"
val missing = cityOrUnknown "ZZZ"
val checked = (known = "Berkeley") andalso (missing = "unknown")
