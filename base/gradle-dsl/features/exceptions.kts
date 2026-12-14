fun parsePositive(text: String): Int {
    val parsed = text.toInt()
    if (parsed <= 0) {
        throw IllegalArgumentException("Expected positive integer, got $text")
    }
    return parsed
}

fun safePositive(text: String): Int =
    try {
        parsePositive(text)
    } catch (_: IllegalArgumentException) {
        0
    }

println(safePositive("12"))
println(safePositive("-4"))
