data class Vec2(val x: Int, val y: Int) {
    operator fun plus(other: Vec2): Vec2 = Vec2(x + other.x, y + other.y)
}

fun main() {
    val sum = Vec2(1, 2) + Vec2(3, 4)
    println(sum)
}
