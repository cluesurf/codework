datatype shape =
    Circle of real
  | Rect of real * real

fun area (Circle r) = Math.pi * r * r
  | area (Rect (w, h)) = w * h

val () =
  print (
    Real.toString (area (Rect (3.0, 4.0))) ^ ", " ^
    Real.toString (area (Circle 2.0)) ^ "\n"
  )
