data class Point(val x: Int, val y: Int)

fun main() {
    val first = Point(3, 4)
    val second = Point(3, 4)
    val moved = first.copy(y = 9)
    println(first == second)
    println(moved)
}
