import kotlin.math.abs

data class Point(val x: Int, val y: Int)

val manhattan: (Point) -> Int = { (x, y) ->
    abs(x) + abs(y)
}

fun main() {
    println(manhattan(Point(-3, 4)))
    println(manhattan(Point(0, 5)))
}
