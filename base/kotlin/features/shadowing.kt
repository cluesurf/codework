fun shadowDemo(): Int {
    val value = "42"
    return value.toInt().let { value ->
        (value * 2).let { value ->
            value
        }
    }
}

fun main() {
    println(shadowDemo())
}
