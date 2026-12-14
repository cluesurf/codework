datatype traffic_light = Red | Yellow | Green

(* Omitting any constructor triggers a compiler nonexhaustive match check. *)
fun nextLight Red = Green
  | nextLight Green = Yellow
  | nextLight Yellow = Red

fun label Red = "Red"
  | label Yellow = "Yellow"
  | label Green = "Green"

val () =
  print (
    label (nextLight Red) ^ ", " ^
    label (nextLight Green) ^ ", " ^
    label (nextLight Yellow) ^ "\n"
  )
