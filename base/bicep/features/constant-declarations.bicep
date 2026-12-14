var MAX_RETRIES = 3

func totalAttempts(baseRetries int, extra int) int => baseRetries + extra

output maxRetries int = MAX_RETRIES
output attempts int = totalAttempts(MAX_RETRIES, 2)
