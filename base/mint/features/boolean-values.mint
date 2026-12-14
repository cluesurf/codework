module Logic {
  fun evaluateFlags : Tuple(Bool, Bool) {
    let isReady = true
    let hasError = false
    let canProceed = isReady && !hasError
    let blocked = !isReady || hasError
    // Integers such as 1 are rejected where Bool is expected.
    {canProceed, blocked}
  }
}
