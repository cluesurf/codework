data class Point(val x: Int, val y: Int)

val point = Point(3, 4)
val same = point == Point(3, 4)
val moved = point.copy(y = 9)

println(same)
println(moved)
