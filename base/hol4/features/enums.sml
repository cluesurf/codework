datatype traffic_light = Red | Yellow | Green

fun nextLight Red = Green
  | nextLight Green = Yellow
  | nextLight Yellow = Red

val fromRed = nextLight Red
val fromGreen = nextLight Green
val fromYellow = nextLight Yellow
val checked = (fromRed = Green) andalso (fromGreen = Yellow) andalso (fromYellow = Red)
