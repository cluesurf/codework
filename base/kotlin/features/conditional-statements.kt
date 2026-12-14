fun recordSign(n: Int, log: MutableList<String>) {
    if (n > 0) {
        log.add("pos")
    } else if (n == 0) {
        log.add("zero")
    } else {
        log.add("neg")
    }
}

fun main() {
    val log = mutableListOf<String>()
    recordSign(4, log)
    recordSign(0, log)
    recordSign(-9, log)
    println(log)
}
