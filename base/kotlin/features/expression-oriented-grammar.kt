fun parity(n: Int): String {
    val label = if (n % 2 == 0) "even" else "odd"
    return label
}

fun main() {
    println(parity(4))
    println(parity(7))
}
