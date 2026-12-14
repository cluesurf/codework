fun formatTotal(price: Int, tax: Int): Int {
    val subtotal = price
    val total = subtotal + tax
    return total
}

fun main() {
    println(formatTotal(100, 8))
    println(formatTotal(25, 0))
}
