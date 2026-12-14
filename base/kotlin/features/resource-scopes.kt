class MockLock(private val log: MutableList<String>) : AutoCloseable {
    init {
        log.add("acquired")
    }

    override fun close() {
        log.add("released")
    }
}

fun main() {
    val normalLog = mutableListOf<String>()
    MockLock(normalLog).use {
        normalLog.add("work")
    }
    println(normalLog)

    val errorLog = mutableListOf<String>()
    try {
        MockLock(errorLog).use {
            throw IllegalStateException("failure")
        }
    } catch (_: IllegalStateException) {
        println(errorLog)
    }
}
