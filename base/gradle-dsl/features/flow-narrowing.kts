fun measure(value: Any): Int = when (value) {
    is String -> value.length
    is Int -> value
    else -> 0
}

println(measure("ada"))
println(measure(42))
