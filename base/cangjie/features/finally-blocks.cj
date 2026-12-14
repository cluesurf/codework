import std.collection.ArrayList

func runWithCleanup(shouldFail: Bool, log: ArrayList<String>): Unit {
    try {
        log.append("open")
        if (shouldFail) {
            throw Exception("operation failed")
        }
    } finally {
        log.append("closed")
    }
}

main() {
    let okLog = ArrayList<String>()
    runWithCleanup(false, okLog)
    println(okLog)

    let errLog = ArrayList<String>()
    try {
        runWithCleanup(true, errLog)
    } catch (_: Exception) {}
    println(errLog)
}
