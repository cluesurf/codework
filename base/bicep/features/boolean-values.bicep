var isReady = true
var hasError = false

output readyAndClean bool = isReady && !hasError
output blockedOrFailed bool = !isReady || hasError
