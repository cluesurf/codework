datatype shape =
    Circle of real
  | Rectangle of real * real

fun area (Circle radius) = Math.pi * radius * radius
  | area (Rectangle (width, height)) = width * height

val () =
  print (
    Real.toString (area (Circle 2.0)) ^ ", " ^
    Real.toString (area (Rectangle (3.0, 4.0))) ^ "\n"
  )
