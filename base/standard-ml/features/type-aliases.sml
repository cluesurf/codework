type point2d = real * real

fun manhattan ((x, y) : point2d) =
  Real.abs x + Real.abs y

val rawPair : real * real = (3.0, 4.0)
val distance = manhattan rawPair

val () =
  print (Real.toString distance ^ "\n")
