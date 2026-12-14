import QtQuick

QtObject {
    function runWithCleanup(shouldFail: bool, log): void {
        try {
            log.push("open")
            if (shouldFail) {
                throw new Error("failure")
            }
        } finally {
            log.push("closed")
        }
    }
}
