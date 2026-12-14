isReady = true
hasError = false

equals(isReady, true):!equals(hasError, true) {
    canProceed = true
} else {
    canProceed = false
}

!equals(isReady, true)|equals(hasError, true) {
    shouldAbort = true
} else {
    shouldAbort = false
}

message("canProceed=$$canProceed shouldAbort=$$shouldAbort")
