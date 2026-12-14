fun parseOrDefault(text: String, fallback: Int): Int =
    try {
        text.toInt()
    } catch (_: NumberFormatException) {
        fallback
    }

fun main() {
    println(parseOrDefault("42", 0))
    println(parseOrDefault("bad", 0))
}
