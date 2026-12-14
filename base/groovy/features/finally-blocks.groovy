void runWithCleanup(boolean shouldFail, List<String> log) {
    log << 'open'
    try {
        if (shouldFail) {
            throw new IllegalStateException('work failed')
        }
    } finally {
        log << 'closed'
    }
}

def okLog = []
runWithCleanup(false, okLog)
assert okLog == ['open', 'closed']

def failLog = []
try {
    runWithCleanup(true, failLog)
} catch (IllegalStateException ignored) {
}
assert failLog == ['open', 'closed']
println([okLog, failLog])
