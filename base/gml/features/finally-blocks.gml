function runWithCleanup(shouldFail, log) {
    try {
        array_push(log, "open");
        if (shouldFail) {
            throw "operation failed";
        }
    } finally {
        array_push(log, "closed");
    }
}
