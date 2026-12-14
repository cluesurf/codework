infix fun Int.divides(other: Int): Boolean = other % this == 0

fun main() {
    println(3 divides 12)
    println(5 divides 12)
}
