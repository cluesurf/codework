datatype shape =
    Circle of real
  | Rectangle of real * real

val pi = 3.141592653589793

fun area (Circle radius) = pi * radius * radius
  | area (Rectangle (width, height)) = width * height

val circleArea = area (Circle 2.0)
val rectangleArea = area (Rectangle (3.0, 4.0))
val checked =
  Real.abs (circleArea - 12.566370614) < 1e~6
  andalso Real.abs (rectangleArea - 12.0) < 1e~9
