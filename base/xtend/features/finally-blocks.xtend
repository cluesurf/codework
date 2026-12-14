import java.util.List

class FinallyBlocks {
    def static void runWithCleanup(boolean shouldFail, List<String> log) {
        try {
            log.add("open")
            if (shouldFail) {
                throw new IllegalStateException("forced failure")
            }
        } finally {
            log.add("closed")
        }
    }

    def static void main(String[] args) {
        val successLog = newArrayList
        runWithCleanup(false, successLog)
        println(successLog) // [open, closed]

        val failureLog = newArrayList
        try {
            runWithCleanup(true, failureLog)
        } catch (IllegalStateException error) {
            println(failureLog) // [open, closed]
        }
    }
}
