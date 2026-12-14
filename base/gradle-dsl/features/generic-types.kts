fun <T> firstOrDefault(items: List<T>, fallback: T): T =
    if (items.isNotEmpty()) items.first() else fallback

println(firstOrDefault(listOf(10, 20), 0))
println(firstOrDefault(emptyList(), "none"))
