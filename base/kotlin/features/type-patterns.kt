fun describeAny(value: Any): Int = when (value) {
    is Int -> value * 2
    is String -> value.length
    else -> 0
}

fun main() {
    println(describeAny(21))
    println(describeAny("hello"))
    println(describeAny(true))
}
