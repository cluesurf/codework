fun describeAny(value: Any?): String = when (value) {
    is Int -> value.toString()
    is String -> value
    is Boolean -> value.toString()
    else -> value.toString()
}

fun main() {
    println(describeAny(42))
    println(describeAny("ok"))
    println(describeAny(true))
}
