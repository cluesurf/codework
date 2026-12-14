data class Point(val x: Int, val y: Int)

fun main() {
    val (x, y) = Point(3, 4)
    val (name, score) = "Ada" to 42
    println("$name: ($x, $y) -> $score")
}
