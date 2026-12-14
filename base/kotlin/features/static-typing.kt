fun lineTotal(unitPrice: Int, quantity: Int): Int = unitPrice * quantity

fun main() {
    val total: Int = lineTotal(15, 3)
    println(total)
}
