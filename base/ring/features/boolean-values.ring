isReady = true
hasError = false
see (isReady and not hasError) + nl
see (not isReady or hasError) + nl
// In Ring, true is 1 and false is 0, so 1 is truthy directly
see (1 and isReady) + nl
