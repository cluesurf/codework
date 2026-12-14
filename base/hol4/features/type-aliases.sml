type point_2d = real * real

fun manhattan ((x, y) : point_2d) : real =
  Real.abs x + Real.abs y

val rawPair = (3.0, 4.0)
val distance = manhattan rawPair
val checked = Real.abs (distance - 7.0) < 1e~9
