fun resolvePort(raw: String): Int {
    val port = run cfg@{
        if (raw.isEmpty()) return@cfg 8080
        raw.toInt()
    }
    return port
}

fun main() {
    println(resolvePort(""))
    println(resolvePort("9000"))
}
