fun sumPair(a: Int, b: Int): Int {
    val left = a + 1
    val right = b + 1
    return left + right
}

fun main() {
    println(sumPair(3, 4))
    println(sumPair(0, 0))
}
