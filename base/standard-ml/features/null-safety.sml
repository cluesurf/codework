fun findCity "BKY" = SOME "Berkeley"
  | findCity _ = NONE

fun cityOrUnknown code =
  Option.getOpt (findCity code, "unknown")

val () =
  print (
    cityOrUnknown "BKY" ^ ", " ^
    cityOrUnknown "ZZZ" ^ "\n"
  )
