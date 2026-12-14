inline fun <reified T> filterByType(items: List<Any>): List<T> {
    val matches = mutableListOf<T>()
    for (item in items) {
        if (item is T) matches.add(item)
    }
    return matches
}

fun main() {
    val mixed: List<Any> = listOf(1, "red", 2, "blue")
    println(filterByType<String>(mixed))
    println(filterByType<Int>(mixed))
}
