fun findCity(code: String): String? =
    if (code == "BKY") "Berkeley" else null

fun cityOrUnknown(code: String): String =
    findCity(code) ?: "unknown"

fun main() {
    println(cityOrUnknown("BKY"))
    println(cityOrUnknown("ZZZ"))
}
