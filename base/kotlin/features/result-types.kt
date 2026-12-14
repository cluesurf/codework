fun parsePort(text: String): Result<Int> {
    val port = text.toIntOrNull()
        ?: return Result.failure(IllegalArgumentException("invalid port"))
    if (port !in 1..65535) {
        return Result.failure(IllegalArgumentException("out of range"))
    }
    return Result.success(port)
}

fun main() {
    for (raw in listOf("8080", "0", "abc")) {
        println("$raw -> ${parsePort(raw)}")
    }
}
