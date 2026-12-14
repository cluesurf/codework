fun measure(value: Any): Int = when (value) {
    is String -> value.length
    is Int -> value
    else -> 0
}

fun main() {
    println(measure("ada"))
    println(measure(42))
}
