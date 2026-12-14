datatype shape =
    Circle of real
  | Rect of real * real

fun area (shape : shape) : real =
  case shape of
      Circle radius => 3.14159 * radius * radius
    | Rect (width, height) => width * height

val rectArea = area (Rect (3.0, 4.0))
val circleArea = area (Circle 2.0)
val checked =
  Real.abs (rectArea - 12.0) < 1e~9
  andalso Real.abs (circleArea - 12.56636) < 1e~5
