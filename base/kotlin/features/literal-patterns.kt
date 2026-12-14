fun httpLabel(code: Int): String = when (code) {
    200 -> "ok"
    404 -> "not_found"
    500 -> "server_error"
    else -> "other"
}

fun main() {
    println(httpLabel(200))
    println(httpLabel(404))
    println(httpLabel(418))
}
