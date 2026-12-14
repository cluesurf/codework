def runWithCleanup(shouldFail :boolean, log) {
    try {
        log.push("open")
        if (shouldFail) {
            throw("boom")
        }
    } finally {
        log.push("closed")
    }
}

def log := [].diverge()
runWithCleanup(false, log)
try { runWithCleanup(true, log) } catch _ {}
println(log.snapshot())
