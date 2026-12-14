datatype traffic_light = Red | Yellow | Green

fun nextLight Red = Green
  | nextLight Green = Yellow
  | nextLight Yellow = Red

fun showLight Red = "Red"
  | showLight Yellow = "Yellow"
  | showLight Green = "Green"

val () =
  print (
    showLight (nextLight Red) ^ ", " ^
    showLight (nextLight Green) ^ ", " ^
    showLight (nextLight Yellow) ^ "\n"
  )
