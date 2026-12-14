fun recordPing(): Unit = Unit

fun verifyUnit(): Boolean {
    val done: Unit = recordPing()
    return done == Unit
}

fun main() {
    println(verifyUnit())
}
