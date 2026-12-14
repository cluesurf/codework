#Requires AutoHotkey v2.0

RunWithCleanup(shouldFail, log) {
    try {
        log.Push("open")
        if shouldFail {
            throw Error("operation failed")
        }
    } finally {
        log.Push("closed")
    }
}

log := []
try {
    RunWithCleanup(true, log)
}
; log == ["open", "closed"]
