fun runWithCleanup(shouldFail: Boolean, log: MutableList<String>) {
    log.add("open")
    try {
        if (shouldFail) {
            throw IllegalStateException("boom")
        }
    } finally {
        log.add("closed")
    }
}

fun main() {
    val okLog = mutableListOf<String>()
    runWithCleanup(false, okLog)
    println(okLog)

    val failLog = mutableListOf<String>()
    try {
        runWithCleanup(true, failLog)
    } catch (_: IllegalStateException) {
        println(failLog)
    }
}
