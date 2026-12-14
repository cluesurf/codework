fun formatPort(port: Int?): String =
    when (val value = port) {
        null -> "default"
        else -> ":$value"
    }

fun main() {
    println(formatPort(8080))
    println(formatPort(null))
}
