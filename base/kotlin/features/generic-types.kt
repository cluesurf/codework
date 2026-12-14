fun <T> firstOrDefault(items: List<T>, fallback: T): T =
    items.firstOrNull() ?: fallback

fun main() {
    val firstNumber = firstOrDefault(listOf(10, 20), 0)
    val firstLabel = firstOrDefault(emptyList<String>(), "none")
    println("$firstNumber $firstLabel")
}
