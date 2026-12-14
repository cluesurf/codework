datatype shape =
    Circle of { radius : real }
  | Rect of { width : real, height : real }

val pi = 3.141592653589793

fun area (shape : shape) : real =
  case shape of
      Circle { radius } => pi * radius * radius
    | Rect { width, height } => width * height

val circleArea = area (Circle { radius = 2.0 })
val rectArea = area (Rect { width = 3.0, height = 4.0 })
val checked =
  Real.abs (circleArea - 12.566370614) < 1e~6
  andalso Real.abs (rectArea - 12.0) < 1e~9
