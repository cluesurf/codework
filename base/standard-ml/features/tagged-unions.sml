datatype shape =
    Circle of real
  | Rect of real * real

fun area shape =
  case shape of
    Circle radius => Math.pi * radius * radius
  | Rect (width, height) => width * height

val () =
  print (
    Real.toString (area (Circle 2.0)) ^ ", " ^
    Real.toString (area (Rect (3.0, 4.0))) ^ "\n"
  )
