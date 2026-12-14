inline fun <reified T> filterByType(items: List<Any>): List<T> =
    items.filterIsInstance<T>()

val mixed: List<Any> = listOf(1, "red", 2, "blue")
println(filterByType<String>(mixed))
println(filterByType<Int>(mixed))
