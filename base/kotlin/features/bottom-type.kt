fun fail(message: String): Nothing {
    throw IllegalArgumentException(message)
}

fun requirePositive(n: Int): Int =
    if (n > 0) n else fail("Expected positive integer, got $n")

fun main() {
    println(requirePositive(8))
}
