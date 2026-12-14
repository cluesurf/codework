fun runWithCleanup(shouldFail: Boolean, log: MutableList<String>) {
    try {
        log.add("open")
        if (shouldFail) {
            throw IllegalStateException("operation failed")
        }
    } finally {
        log.add("closed")
    }
}

val normalLog = mutableListOf<String>()
runWithCleanup(false, normalLog)
println(normalLog)

val failureLog = mutableListOf<String>()
try {
    runWithCleanup(true, failureLog)
} catch (_: IllegalStateException) {
    println(failureLog)
}
