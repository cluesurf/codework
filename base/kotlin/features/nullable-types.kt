fun findNick(id: Int): String? =
    if (id == 1) "ada" else null

fun nickLength(id: Int): Int {
    val nick = findNick(id)
    return if (nick != null) nick.length else 0
}

fun main() {
    println(nickLength(1))
    println(nickLength(9))
}
