fun isWeekend(day: String): Boolean = when (day) {
    "Sat", "Sun" -> true
    else -> false
}

fun main() {
    println(isWeekend("Sat"))
    println(isWeekend("Sun"))
    println(isWeekend("Mon"))
}
