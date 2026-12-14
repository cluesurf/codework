fun parsePositive(text: String): Int {
    val value = text.toInt()
    if (value <= 0) throw IllegalArgumentException("must be positive")
    return value
}

fun safePositive(text: String): Int =
    try { parsePositive(text) }
    catch (_: Exception) { 0 }

fun main() {
    println(safePositive("12"))
    println(safePositive("-4"))
}
