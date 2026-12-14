isReady = (1 == 1)
hasError = (1 == 0)
canRun = isReady && !hasError
blocked = !isReady || hasError
print sprintf("canRun=%d blocked=%d", canRun, blocked)
